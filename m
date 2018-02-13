From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapmap: init at 0.5.0
Date: Tue, 13 Feb 2018 22:57:30 +0000
Message-ID: <34904.c365434128@nixpkgs.nixlore.dev>
In-Reply-To: <34904@nixpkgs.nixlore.dev>
References: <34904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34904#issuecomment-365434128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34904&attempt_id=5331a8f8-2932-43c3-83f4-9a89ff647aa3)

Partial log (click to expand)
```
g++ -Wl,-rpath,/nix/store/lc14313s5cnzpmzwmfkd3is9xjqgfi4p-qtbase-5.10.0/lib -o mapmap AboutDialog.o Commands.o ConsoleWindow.o Element.o Ellipse.o MM.o MainApplication.o MainWindow.o MappingGui.o MappingItemDelegate.o MappingListModel.o MapperGLCanvas.o MapperGLCanvasToolbar.o Mapping.o MappingManager.o Mesh.o MetaObjectRegistry.o OscInterface.o OscReceiver.o OutputGLCanvas.o OutputGLWindow.o Paint.o PaintGui.o Polygon.o PreferenceDialog.o ProjectLabels.o ProjectReader.o ProjectWriter.o Serializable.o Shape.o ShapeControlPainter.o ShapeGraphicsItem.o UidAllocator.o Util.o VideoImpl.o VideoUriDecodeBinImpl.o VideoV4l2SrcImpl.o VideoShmSrcImpl.o main.o qtpropertybrowser.o qtpropertymanager.o qteditorfactory.o qtvariantproperty.o qttreepropertybrowser.o qtbuttonpropertybrowser.o qtgroupboxpropertybrowser.o qtpropertybrowserutils.o fileedit.o filepathmanager.o fileeditfactory.o variantmanager.o variantfactory.o qrc_translation.o qrc_documentation.o qrc_interface.o moc_AboutDialog.o moc_ConsoleWindow.o moc_Element.o moc_Ellipse.o moc_MainWindow.o moc_MappingGui.o moc_MappingItemDelegate.o moc_MappingListModel.o moc_MapperGLCanvas.o moc_MapperGLCanvasToolbar.o moc_Mapping.o moc_Mesh.o moc_OutputGLCanvas.o moc_OutputGLWindow.o moc_Paint.o moc_PaintGui.o moc_Polygon.o moc_PreferenceDialog.o moc_Quad.o moc_Serializable.o moc_Shape.o moc_Triangle.o moc_qtpropertybrowserutils_p.o moc_fileedit.o moc_filepathmanager.o moc_fileeditfactory.o moc_variantmanager.o moc_variantfactory.o   -L/nix/store/i7zgfnqikkn1xyq26amh21f20dikjhwc-mesa-noglu-17.3.3/lib -L/nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib -L/nix/store/ixmn62cp9cxzmbib39acyfvzr2x0npc8-gstreamer-1.12.3/lib -L/nix/store/8hdwm6c3r0gd4fars5f23dk0wbf3cczp-gst-plugins-base-1.12.3/lib -lgstapp-1.0 -lgstbase-1.0 -lgstpbutils-1.0 -lgstreamer-1.0 -lgobject-2.0 -lglib-2.0 -L/nix/store/rl7fiapa8nqrfa0y1g4fzv88alg2y9v0-liblo-0.26/lib -llo -L/nix/store/pir9gyi4s5ly7n0sr6n1vwgmjvz5z8zv-libX11-1.6.5/lib -lX11 -L/nix/store/lc14313s5cnzpmzwmfkd3is9xjqgfi4p-qtbase-5.10.0/lib -lQt5OpenGL -L/lib -lQt5Widgets -L/nix/store/9wk9mwfvgjqjavndzcnzni4iyywdwvg1-qtmultimedia-5.10.0/lib -lQt5Multimedia -lQt5Gui -lQt5Xml -lQt5Network -lQt5Core -lGL -lpthread
glibPreInstallPhase
glibPreInstallPhase
installing
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
rm: cannot remove '/build/__nix_qt5__': No such file or directory
builder for '/nix/store/rvw2rsam7jmpckglf1c3bipz1dg11arv-mapmap-0.5.0.drv' failed with exit code 1
error: build of '/nix/store/rvw2rsam7jmpckglf1c3bipz1dg11arv-mapmap-0.5.0.drv' failed
```
