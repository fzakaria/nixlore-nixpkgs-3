From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] gnome3.20: init at 3.20.0
Date: Tue, 29 Mar 2016 09:21:55 +0000
Message-ID: <14290.c202796733@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290#issuecomment-202796733
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/tmp/nix-build-aisleriot-3.20.1.drv-0/aisleriot-3.20.1/src/board-noclutter.c:3423: undefined reference to `gtk_widget_class_set_css_name'
collect2: error: ld returned 1 exit status
Makefile:606: recipe for target 'sol' failed
make[4]: *** [sol] Error 1
make[4]: Leaving directory '/tmp/nix-build-aisleriot-3.20.1.drv-0/aisleriot-3.20.1/src'
Makefile:896: recipe for target 'all-recursive' failed
make[3]: *** [all-recursive] Error 1
make[3]: Leaving directory '/tmp/nix-build-aisleriot-3.20.1.drv-0/aisleriot-3.20.1/src'
Makefile:519: recipe for target 'all' failed
make[2]: *** [all] Error 2
make[2]: Leaving directory '/tmp/nix-build-aisleriot-3.20.1.drv-0/aisleriot-3.20.1/src'
Makefile:497: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-aisleriot-3.20.1.drv-0/aisleriot-3.20.1'
Makefile:428: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/jc6x2696wd3li1al1mardsz6826ih182-aisleriot-3.20.1.drv’ failed with exit code 2
error: build of ‘/nix/store/jc6x2696wd3li1al1mardsz6826ih182-aisleriot-3.20.1.drv’ failed
```
