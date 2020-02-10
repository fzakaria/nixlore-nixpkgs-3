From: "y-usuzumi" <y-usuzumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Theme is broken on several tabs of systemsettings5
Date: Mon, 10 Feb 2020 13:57:55 +0000
Message-ID: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713
X-GitHub-Login: y-usuzumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On the Plasma 5 desktop, theme is broken on several tabs of systemsettings5. This happens on both plasma desktop 5.16.5 and 5.17.5

**To Reproduce**
Steps to reproduce the behavior:
1. Launch System settings
2. Switch to the "Display and Monitor" tab
3. Notice the broken theme:

![image](https://user-images.githubusercontent.com/1560189/74155831-2a5c2d00-4c50-11ea-956f-71ac5382e69c.png)


**Expected behavior**
Theme should work properly

**Additional context**
If run from the terminal, the following log is displayed when switching the tab:

```
org.kde.kcoreaddons: Error loading plugin "kcm_kscreen" "The shared library was not found." 
Plugin search paths are ("/nix/store/dkm6jsa0apc7vlpdkslpvsxw1qr7kxh2-python3-3.7.6/lib/qt-5.12.6/plugins", "/run/wrappers/lib/qt-5.12.6/plugins", "/home/kj/.nix-profile/lib/qt-5.12.6/plugins", "/etc/profiles/per-user/kj/lib/qt-5.12.6/plugins", "/nix/var/nix/profiles/default/lib/qt-5.12.6/plugins", "/run/current-system/sw/lib/qt-5.12.6/plugins", "/nix/store/p4vbc0aqsj22f38fniixm0mc9binmal6-systemsettings-5.17.5-bin/lib/qt-5.12.6/plugins", "/nix/store/5h2d5lmhxy4b5ad6h41y8gxa5rd20q4a-plasma-workspace-5.17.5/lib/qt-5.12.6/plugins", "/nix/store/pwkk4w00kvddfyzdv9g0z0531mjv6ddj-qtlocation-5.12.6-bin/lib/qt-5.12.6/plugins", "/nix/store/kwxxwfd3vyz9aw16wyi031ll776rr7hx-libkscreen-5.17.5/lib/qt-5.12.6/plugins", "/nix/store/n1xfvr02f5l81gjap4v51jqc7dc7y8jp-kwin-5.17.5-bin/lib/qt-5.12.6/plugins", "/nix/store/rpy458gzc6rpgszwi1hpinsrv3yr3p6f-breeze-qt5-5.17.5-bin/lib/qt-5.12.6/plugins", "/nix/store/9rm257fgzpb5nhf2swhqvmh15yb4zbg1-frameworkintegration-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/3kfyqzz0chffhrlfcd3z0y03624z57aa-qtsensors-5.12.6-bin/lib/qt-5.12.6/plugins", "/nix/store/sprs2s1m8xgqf4kspl5pnwmfxf3ll0mw-ktexteditor-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/28chnah4xmkb1j9mb8b6m0cpl65qdys7-kscreenlocker-5.17.5/lib/qt-5.12.6/plugins", "/nix/store/jqnydkyplv1s0l7sqavh6qk3g3ay5lpn-plasma-framework-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/wkfp1h7xja24gw5y71ixmsj0y7zq1vic-kdelibs4support-5.66.0/lib/qt-5.12.6/plugins", "/nix/store/94wk9psqhasi9wysh96abdxnqhq08bzc-kemoticons-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/fhi739yhv9bapk09a071pi2gips3x6vy-kplotting-5.66.0/lib/qt-5.12.6/plugins", "/nix/store/462sx9hz9bij1piwbdqbj04fiaz43sw9-baloo-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/krphqcq0dv1h9psa4qwgr0lbxy6r19k3-kidletime-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/b8jwp7i8hrbdkrzd95cnv7vm0w4h3rk1-kfilemetadata-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/17j1xi89yz969vq0nh58w7xzfjdp3l64-qtmultimedia-5.12.6-bin/lib/qt-5.12.6/plugins", "/nix/store/vpclqcmcwsgxwsw2nj4d779xqva6i6i2-khtml-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/0yh5jm2488m40b4r4iwdvmgwdc05dnsq-kio-5.66.0/lib/qt-5.12.6/plugins", "/nix/store/z2l2h5idnn45ybbmpkgbnqy43jai0ni2-phonon-4.11.1/lib/qt-5.12.6/plugins", "/nix/store/25acay6sf1nc7dcal25gb9pqr9d3rp3z-kxmlgui-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/sgpsgpwkzkz61rcc5f5jlrjdy3fa37hi-ktextwidgets-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/i4kb53jjn7g1a9cbs96944mfw75igyra-kcompletion-5.66.0/lib/qt-5.12.6/plugins", "/nix/store/gjhx2ng2ggsw9lbihk59l2ynvr1b8q14-sonnet-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/zwx96j7gllhckvran7ab2fqcdxn96fv4-kiconthemes-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/6m98b8nkyvcy19i1jmzha3rf45s65wnh-kitemviews-5.66.0/lib/qt-5.12.6/plugins", "/nix/store/3vqwlbm2wl90vy91ky11wnvdmzabbv6r-kglobalaccel-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/xchw8xyppk5q750kfbaic52zq6d5ll1g-kwindowsystem-5.66.0/lib/qt-5.12.6/plugins", "/nix/store/zcnjc2dybpkdhiskgmspyk2ajd89asax-kguiaddons-5.66.0/lib/qt-5.12.6/plugins", "/nix/store/4pcp8z5hfdhs46gf1si5wpiqshxg86wb-kwidgetsaddons-5.66.0/lib/qt-5.12.6/plugins", "/nix/store/1v8ja8988gk5p5m91nnyi27pc622521z-kauth-5.66.0/lib/qt-5.12.6/plugins", "/nix/store/09v7c5gn755varmy8nm5vi1r556dkpyk-kconfigwidgets-5.66.0-dev/lib/qt-5.12.6/plugins", "/nix/store/gsrc9z7jls62kgwhyh0xxdvlb30bsysf-ki18n-5.66.0-bin/lib/qt-5.12.6/plugins", "/nix/store/pfsm8mmw5vi2b7xfavlkawl9yqal71ak-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins", "/nix/store/rp9zgzm1s5bw8545mhyihmksaxc9zfyv-qtdeclarative-5.12.6-bin/lib/qt-5.12.6/plugins", "/nix/store/55arwwspz5sjx2qc65wy66i6kkazrd74-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins", "/nix/store/6vypqvbkj9jwf4lrjmgm3p8s2xn4addp-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins", "/nix/store/gbbgnr20a3wia424qrd5rrp6630pn75k-fcitx-with-plugins-4.2.9.6/lib/qt4/plugins", "/nix/store/p4vbc0aqsj22f38fniixm0mc9binmal6-systemsettings-5.17.5-bin/bin") 
The environment variable QT_PLUGIN_PATH might be not correctly set
QQmlEngine::setContextForObject(): Object already has a QQmlContext
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/Screen.qml:50: TypeError: Value is null and could not be converted to an object
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/main.qml:28: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/main.qml:27: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/Screen.qml:48: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/Screen.qml:59: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/Screen.qml:57: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/main.qml:116: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/main.qml:116: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/Screen.qml:48: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/main.qml:116: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/OutputPanel.qml:93:12: QML RotationButton: Binding loop detected for property "height"
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/OutputPanel.qml:90:12: QML RotationButton: Binding loop detected for property "height"
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/OutputPanel.qml:87:12: QML RotationButton: Binding loop detected for property "height"
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/OutputPanel.qml:84:12: QML RotationButton: Binding loop detected for property "height"
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/Output.qml:80: ReferenceError: units is not defined
file:///nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/share/kpackage/kcms/kcm_kscreen/contents/ui/Output.qml:90: ReferenceError: units is not defined
```

**Metadata**
```
[root@DCHORUS-LEGION-NIXOS:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.17, NixOS, 20.03pre212208.8130f3c1c2b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre212208.8130f3c1c2b"`
 - channels(kj): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79713
