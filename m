From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build webkitgtk
Date: Sun, 16 Nov 2014 12:50:52 +0000
Message-ID: <5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5003
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the staging merge into master I think webkitgtk cannot compile anymore, or maybe due to some upgrade?

```
[ 84%] Building CXX object Source/WebCore/CMakeFiles/GObjectDOMBindings.dir/__/__/DerivedSources/webkitdom/WebKitDOMVideoTrackList.cpp.o
^[[q^[[pbuilding lib/libGObjectDOMBindings.a
Linking CXX static library ../../lib/libGObjectDOMBindings.a
/nix/store/vi0wcqxwxqrrnmpm0mxbq84rgw7s16xw-binutils-2.23.1/bin/ar: `u' modifier ignored since `D' is the default (see `U')
^[[q[ 84%] Built target GObjectDOMBindings
^[[q^[[pbuilding Source/WebKit2/CMakeFiles/WebKit2-fake-api-headers.dir/all
^[[pbuilding Source/WebKit2/CMakeFiles/WebKit2-fake-api-headers.dir/depend
Scanning dependencies of target WebKit2-fake-api-headers
^[[q^[[pbuilding DerivedSources/ForwardingHeaders/webkit2gtk/webkit2
[ 84%] Generating ../../DerivedSources/ForwardingHeaders/webkit2gtk/webkit2
^[[q^[[pbuilding DerivedSources/ForwardingHeaders/webkit2gtk-webextension/webkit2
[ 84%] Generating ../../DerivedSources/ForwardingHeaders/webkit2gtk-webextension/webkit2
^[[q[ 84%] Built target WebKit2-fake-api-headers
^[[q^[[pbuilding Source/WebKit2/CMakeFiles/WebKit2.dir/all
^[[pbuilding DerivedSources/webkit2gtk/InspectorGResourceBundle.xml
[ 84%] Generating ../../DerivedSources/webkit2gtk/InspectorGResourceBundle.xml
/nix/store/kly624h55gf91frdhn8fjzi6xricgkzk-bash-4.2-p53/bin/bash: ../../../Tools/gtk/generate-inspector-gresource-manifest.py: /usr/bin/env: bad interpreter: No such file or directory
make[2]: *** [DerivedSources/webkit2gtk/InspectorGResourceBundle.xml] Error 126
^[[qmake[1]: *** [Source/WebKit2/CMakeFiles/WebKit2.dir/all] Error 2
^[[qmake: *** [all] Error 2
^[[q^[[q^[[qbuilder for `/nix/store/jzr2626y7fss0hxgaa35nm63r2n6p1g6-webkitgtk-2.6.2.drv' failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5003
