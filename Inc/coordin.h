#ifndef COORDIN_H
#define COORDIN_H

struct polar
{
    double distance; // 距离
    double angle;    // 角度
};

struct rect
{
    double x; // 横坐标
    double y; // 纵坐标
};  

polar rect_to_polar(rect xypos);
void show_polar(polar dapos);
#endif // COORDIN_H