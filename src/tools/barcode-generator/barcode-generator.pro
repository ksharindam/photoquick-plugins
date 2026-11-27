HEADERS = $$files(*.h)
SOURCES = $$files(*.cpp)

TARGET  = $$qtLibraryTarget(barcode-generator)
DESTDIR = ../..
INCLUDEPATH += $$DESTDIR

TEMPLATE        = lib
CONFIG         += plugin
QMAKE_LFLAGS   += -s
LIBS           += 
QT             += widgets

MOC_DIR =     $$DESTDIR/build
OBJECTS_DIR = $$DESTDIR/build

unix {
    INSTALLS += target
    target.path = /usr/local/share/photoquick/plugins
}

