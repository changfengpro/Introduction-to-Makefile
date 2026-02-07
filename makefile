##########################################################################################################################
# Generic Makefile for C++ Project
# Target: coordin
# Date: Fri Feb 06 2026
##########################################################################################################################

######################################
# target
######################################
TARGET = coordin

######################################
# building variables
######################################
# debug build?
DEBUG = 1
# optimization
OPT = -Og

#######################################
# paths
######################################
# Build path
BUILD_DIR = build
# Source directory
SRC_DIR = Src
# Include directory
INC_DIR = Inc

######################################
# source (自动发现源文件)[2,5,6](@ref)
######################################
# 自动查找所有C++源文件[5,8](@ref)
CXX_SOURCES = $(wildcard $(SRC_DIR)/*.cpp)

#######################################
# binaries
#######################################
ifdef GCC_PATH
CXX = $(GCC_PATH)/g++
else
CXX = g++
endif

#######################################
# CXXFLAGS
#######################################
# compiler flags
CXXFLAGS = $(ARCH) -Wall -Wextra -std=c++17

# debug flags
ifeq ($(DEBUG), 1)
CXXFLAGS += -g -O0
else
CXXFLAGS += -O2
endif

# includes (指向Inc目录)[2,5](@ref)
CXX_INCLUDES = -I$(INC_DIR)

# Generate dependency information[3,4](@ref)
CXXFLAGS += -MMD -MP

#######################################
# LDFLAGS
#######################################
LDFLAGS = 
LIBS = 

# 自动生成的对象文件列表 (保留目录结构)[6,8](@ref)
OBJECTS = $(CXX_SOURCES:$(SRC_DIR)/%.cpp=$(BUILD_DIR)/%.o)
# 依赖文件列表
DEPS = $(OBJECTS:.o=.d)

# default action: build all
all: $(BUILD_DIR)/$(TARGET)

#######################################
# build the application
#######################################
# 设置源代码搜索路径[6,7](@ref)
vpath %.cpp $(SRC_DIR)

# 编译规则：从Src目录编译到build目录
$(BUILD_DIR)/%.o: %.cpp | $(BUILD_DIR)
	$(CXX) -c $(CXXFLAGS) $(CXX_INCLUDES) -o $@ $<

# 链接规则
$(BUILD_DIR)/$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) $(LDFLAGS) $(LIBS) -o $@

# 创建构建目录
$(BUILD_DIR):
	mkdir $@

#######################################
# clean up
#######################################
clean:
	-rmdir /s /q $(BUILD_DIR)

#######################################
# dependencies (包含所有依赖文件)[3,4](@ref)
#######################################
-include $(DEPS)

# additional targets for convenience
.PHONY: all clean rebuild

rebuild: clean 
	$(MAKE) -j12

# display info (显示详细信息)
info:
	@chcp 65001 >nul && echo ----------------               
	@chcp 65001 >nul && echo === 项目信息 ===
	@chcp 65001 >nul && echo 项目名称: $(TARGET)
	@chcp 65001 >nul && echo 源文件目录: $(SRC_DIR)
	@chcp 65001 >nul && echo 发现的源文件: $(CXX_SOURCES)
	@chcp 65001 >nul && echo 生成的目标文件: $(OBJECTS)

# *** EOF ***



