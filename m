From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad-unstable: 2018-03-10 -> 2018-06-12
Date: Wed, 13 Jun 2018 00:33:19 +0000
Message-ID: <41818.c396776532@nixpkgs.nixlore.dev>
In-Reply-To: <41818@nixpkgs.nixlore.dev>
References: <41818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41818#issuecomment-396776532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41818&attempt_id=1efd32b5-de6f-4f0a-a2c1-e3d6726e3265)

Attempted: kicad-unstable

Partial log (click to expand)
```
shrinking /nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12/bin/dxf2idf
shrinking /nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12/bin/idf2vrml
shrinking /nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12/bin/kicad-ogltest
shrinking /nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12/bin/kicad2step
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12/lib  /nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12/bin
patching script interpreter paths in /nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12
/nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12/share/kicad/scripting/plugins/touch_slider_wizard.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
checking for references to /build in /nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12...
/nix/store/av4dwl5d2371wc523chxg091il57jw0p-kicad-unstable-2018-06-12
```
