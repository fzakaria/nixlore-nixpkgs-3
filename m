From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: libgcrypt11 url not working
Date: Wed, 24 Feb 2016 14:10:23 +0000
Message-ID: <13363.c188270968@nixpkgs.nixlore.dev>
In-Reply-To: <13363@nixpkgs.nixlore.dev>
References: <13363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13363#issuecomment-188270968
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmmm

```
building path(s) ‘/nix/store/zjwar6z27r2dna9bd33cr3zq19xpzc2p-unit-script’
building path(s) ‘/nix/store/g0f93z9zv1x189fr989hl2dyaiyjxdng-unit-container-.service’
building path(s) ‘/nix/store/9b2ysd70lvayc0m5yddsmgn6in4if0y1-unit-script’
building path(s) ‘/nix/store/njj8ziiffsvq8hjq5mpyj6084khqs1ci-unit-script’
building path(s) ‘/nix/store/83mli5w5pmv1mwczq47symp6h63xgyv2-unit-mysql.service’
building path(s) ‘/nix/store/y3g2g62nz4s3ikvgx2rcmpmyhn0pydmy-unit-avahi-daemon.service’
building path(s) ‘/nix/store/kxqyslh7q6msr99y21d6hp38vpk3sxx1-unit-script’
building path(s) ‘/nix/store/kn0w0m027aigadj08bip3d8i8l91hlhf-unit-script’
building path(s) ‘/nix/store/1p5aqcl77hs3qnj3jv2hdayc29061wbp-unit-pcscd.service’
building path(s) ‘/nix/store/zazi15j7jpzhiw8cfkc8b7zzxpq404pf-unit-nix-gc.service’
building path(s) ‘/nix/store/agdahvdjkm4486parrmjyrf209rrj7l7-unit-script’
building path(s) ‘/nix/store/xwvsnrxlrrrkl4gsj0r3awzz7zxvzqaf-unit-script’
building path(s) ‘/nix/store/scjx8ja11lcl3q1kv5kcg0xnnq4r05ah-unit-post-resume.service’
building path(s) ‘/nix/store/xjcjzl2ygsa6m73882l2cwgrdrpljr2q-unit-network-addresses-vboxnet0.service’
building path(s) ‘/nix/store/1bmfny9m5ayp9w6wd95dvh03znwzbrri-unit-script’
building path(s) ‘/nix/store/1cmi736ww9sh4ix6v68s189hcr9hyclw-unit-sshd.service’
[  7%] Building CXX object src/CMakeFiles/qtruby4shared.dir/marshall_types.cpp.o
building path(s) ‘/nix/store/4qx29xmzi6xkpdnpjca71022slfw4cyk-unit-nixos-upgrade.service’
building path(s) ‘/nix/store/v2z5jnfp1k2jm7wwplpcmbwar9ls07xp-virtualbox-5.0.12-4.1.17’
In file included from /nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/include/ruby-2.3.0/ruby.h:33:0,
                 from /tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall.h:14,
                 from /tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall_types.h:28,
                 from /tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall_types.cpp:19:
/tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall_types.cpp: In function 'void show_exception_message()':
/nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/include/ruby-2.3.0/ruby/ruby.h:882:52: error: '__builtin_choose_expr' was not declared in this scope
      OBJ_WB_UNPROTECT((VALUE)(obj)), ((VALUE)(obj))))
                                                    ^
/nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/include/ruby-2.3.0/ruby/ruby.h:1039:48: note: in definition of macro 'RARRAY_CONST_PTR'
 #define RARRAY_CONST_PTR(a) rb_array_const_ptr(a)
                                                ^
/nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/include/ruby-2.3.0/ruby/ruby.h:1059:50: note: in expansion of macro 'RB_OBJ_WB_UNPROTECT_FOR'
 #define RARRAY_PTR(a) ((VALUE *)RARRAY_CONST_PTR(RB_OBJ_WB_UNPROTECT_FOR(ARRAY, a)))
                                                  ^
/tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall_types.cpp:82:21: note: in expansion of macro 'RARRAY_PTR'
     VALUE message = RARRAY_PTR(bt)[0];
                     ^
building path(s) ‘/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules’
'/nix/store/gi6akkws6irmnpmm2kwbdh7c92aakk0f-systemd-228/lib/udev/rules.d/60-cdrom_id.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/60-cdrom_id.rules'
'/nix/store/gi6akkws6irmnpmm2kwbdh7c92aakk0f-systemd-228/lib/udev/rules.d/60-persistent-storage.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/60-persistent-storage.rules'
'/nix/store/gi6akkws6irmnpmm2kwbdh7c92aakk0f-systemd-228/lib/udev/rules.d/80-drivers.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/80-drivers.rules'
'/nix/store/5897pkq291na756y7a5mi6ih83kc3chn-lvm2-2.02.140/lib/udev/rules.d/10-dm.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/10-dm.rules'
'/nix/store/5897pkq291na756y7a5mi6ih83kc3chn-lvm2-2.02.140/lib/udev/rules.d/11-dm-lvm.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/11-dm-lvm.rules'
'/nix/store/5897pkq291na756y7a5mi6ih83kc3chn-lvm2-2.02.140/lib/udev/rules.d/13-dm-disk.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/13-dm-disk.rules'
'/nix/store/5897pkq291na756y7a5mi6ih83kc3chn-lvm2-2.02.140/lib/udev/rules.d/95-dm-notify.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/95-dm-notify.rules'
'/nix/store/pkam1pax1b46n2bzn3axkd3zi158a7fn-mdadm-3.3.4/lib/udev/rules.d/63-md-raid-arrays.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/63-md-raid-arrays.rules'
'/nix/store/pkam1pax1b46n2bzn3axkd3zi158a7fn-mdadm-3.3.4/lib/udev/rules.d/64-md-raid-assembly.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/64-md-raid-assembly.rules'
'/nix/store/1g065skdvwiawisfi4w1glm0cgn6p0yk-bcache-tools-1.0.7/lib/udev/rules.d/69-bcache.rules' -> '/nix/store/wzw7hc69k342zy58s090c64zh743c1j3-udev-rules/69-bcache.rules'
building path(s) ‘/nix/store/r3fjbpp92fsbvaawmf5zn1kdhp8c374d-unit-script’
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DHAVE_QT5 -DHAVE_X11 -DRESOURCES_DIR=\"/nix/store/13q30hcda7mj8b8kwabz0k7jqzvy6myy-QuiteRSS-0.18.2/share/quiterss\" -DQT_NO_DEBUG -DQT_WEBKITWIDGETS_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_WEBKIT_LIB -DQT_MULTIMEDIA_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_XML_LIB -DQT_SQL_LIB -DQT_CORE_LIB -I. -Isrc -Isrc/application -Isrc/common -Isrc/main -Isrc/database -Isrc/downloads -Isrc/feedsview -Isrc/newsfilters -Isrc/newsview -Isrc/notifications -Isrc/plugins -Isrc/adblock -Isrc/network -Isrc/webview -I3rdparty/qftp -I3rdparty/qtsingleapplication -I3rdparty -I3rdparty/sqlitex -Ilang -I/nix/store/azwmymyxkhj1f53k0hkk2ri6dshlg6rh-sqlite-3.9.2/include -Itmp.u1jfZ1bh8H/include -Itmp.u1jfZ1bh8H/include/QtWebKitWidgets -Itmp.u1jfZ1bh8H/include/QtPrintSupport -Itmp.u1jfZ1bh8H/include/QtWidgets -Itmp.u1jfZ1bh8H/include/QtWebKit -Itmp.u1jfZ1bh8H/include/QtMultimedia -Itmp.u1jfZ1bh8H/include/QtGui -Itmp.u1jfZ1bh8H/include/QtNetwork -Itmp.u1jfZ1bh8H/include/QtXml -Itmp.u1jfZ1bh8H/include/QtSql -Itmp.u1jfZ1bh8H/include/QtCore -Irelease/moc -I/nix/store/9dcg7cg512miligpa9ypcn0sym60c56q-mesa-noglu-11.0.8/include -I. -Itmp.u1jfZ1bh8H/mkspecs/linux-g++ -o release/obj/optionsdialog.o src/optionsdialog.cpp
building path(s) ‘/nix/store/zjwar6z27r2dna9bd33cr3zq19xpzc2p-unit-script’
building path(s) ‘/nix/store/g0f93z9zv1x189fr989hl2dyaiyjxdng-unit-container-.service’
building path(s) ‘/nix/store/9b2ysd70lvayc0m5yddsmgn6in4if0y1-unit-script’
building path(s) ‘/nix/store/njj8ziiffsvq8hjq5mpyj6084khqs1ci-unit-script’
building path(s) ‘/nix/store/83mli5w5pmv1mwczq47symp6h63xgyv2-unit-mysql.service’
building path(s) ‘/nix/store/y3g2g62nz4s3ikvgx2rcmpmyhn0pydmy-unit-avahi-daemon.service’
building path(s) ‘/nix/store/kxqyslh7q6msr99y21d6hp38vpk3sxx1-unit-script’
building path(s) ‘/nix/store/kn0w0m027aigadj08bip3d8i8l91hlhf-unit-script’
building path(s) ‘/nix/store/1p5aqcl77hs3qnj3jv2hdayc29061wbp-unit-pcscd.service’
building path(s) ‘/nix/store/zazi15j7jpzhiw8cfkc8b7zzxpq404pf-unit-nix-gc.service’
building path(s) ‘/nix/store/agdahvdjkm4486parrmjyrf209rrj7l7-unit-script’
building path(s) ‘/nix/store/xwvsnrxlrrrkl4gsj0r3awzz7zxvzqaf-unit-script’
building path(s) ‘/nix/store/scjx8ja11lcl3q1kv5kcg0xnnq4r05ah-unit-post-resume.service’
building path(s) ‘/nix/store/xjcjzl2ygsa6m73882l2cwgrdrpljr2q-unit-network-addresses-vboxnet0.service’
building path(s) ‘/nix/store/1bmfny9m5ayp9w6wd95dvh03znwzbrri-unit-script’
building path(s) ‘/nix/store/1cmi736ww9sh4ix6v68s189hcr9hyclw-unit-sshd.service’
[  7%] Building CXX object src/CMakeFiles/qtruby4shared.dir/marshall_types.cpp.o
building path(s) ‘/nix/store/4qx29xmzi6xkpdnpjca71022slfw4cyk-unit-nixos-upgrade.service’
building path(s) ‘/nix/store/v2z5jnfp1k2jm7wwplpcmbwar9ls07xp-virtualbox-5.0.12-4.1.17’
In file included from /nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/include/ruby-2.3.0/ruby.h:33:0,
                 from /tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall.h:14,
                 from /tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall_types.h:28,
                 from /tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall_types.cpp:19:
/tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall_types.cpp: In function 'void show_exception_message()':
/nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/include/ruby-2.3.0/ruby/ruby.h:882:52: error: '__builtin_choose_expr' was not declared in this scope
      OBJ_WB_UNPROTECT((VALUE)(obj)), ((VALUE)(obj))))
                                                    ^
/nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/include/ruby-2.3.0/ruby/ruby.h:1039:48: note: in definition of macro 'RARRAY_CONST_PTR'
 #define RARRAY_CONST_PTR(a) rb_array_const_ptr(a)
                                                ^
/nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/include/ruby-2.3.0/ruby/ruby.h:1059:50: note: in expansion of macro 'RB_OBJ_WB_UNPROTECT_FOR'
 #define RARRAY_PTR(a) ((VALUE *)RARRAY_CONST_PTR(RB_OBJ_WB_UNPROTECT_FOR(ARRAY, a)))
                                                  ^
/tmp/nix-build-qtruby-4.14.3.drv-0/qtruby-4.14.3/src/marshall_types.cpp:82:21: note: in expansion of macro 'RARRAY_PTR'
     VALUE message = RARRAY_PTR(bt)[0];
                     ^
src/CMakeFiles/qtruby4shared.dir/build.make:110: recipe for target 'src/CMakeFiles/qtruby4shared.dir/marshall_types.cpp.o' failed
make[2]: *** [src/CMakeFiles/qtruby4shared.dir/marshall_types.cpp.o] Error 1
CMakeFiles/Makefile2:525: recipe for target 'src/CMakeFiles/qtruby4shared.dir/all' failed
make[1]: *** [src/CMakeFiles/qtruby4shared.dir/all] Error 2
Makefile:127: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/w7k87mwn9bcidssfpqbn08z2sg88q7mk-qtruby-4.14.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/vd148qh8kxwcg5dwh0xzkzlkvvjb9by9-kdebindings-4.14.3.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/i10j93l0ap2ydvs93b4mji4nfbbrlvmj-winetricks-20160109-src’
building path(s) ‘/nix/store/l59hsjlddm4slm4i53yazwhszl5vddrr-xserver.conf’
building path(s) ‘/nix/store/y69i9jhj5y3793q3kzscaspjwg29k9sv-xsession’
cannot build derivation ‘/nix/store/a8imaryqyi1r5ffhhk73432qjrpjcrxa-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9dskb1xpprgj3bzqv6cnl9yfzzrv1vvr-nixos-system-subi-16.03.git.5648245.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9dskb1xpprgj3bzqv6cnl9yfzzrv1vvr-nixos-system-subi-16.03.git.5648245.drv’ failed
root@subi:~# 
```
