#include<stdio.h>

int fun(int n, int i)
{
    if(i > n)
    {
        return 1;
    }
    printf("%d\n",i);
    fun(n , i+ 1);
    //printf("%d\n", i-1);
    if (i < n)
        printf("%d\n", i);
    
}
int main()
{
    fun(3 , 1);
}