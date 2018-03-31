From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.10.0 -> 1.10.3
Date: Sat, 31 Mar 2018 10:40:44 +0000
Message-ID: <38202.c377683879@nixpkgs.nixlore.dev>
In-Reply-To: <38202@nixpkgs.nixlore.dev>
References: <38202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38202#issuecomment-377683879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38202&attempt_id=6cacdd83-1380-4a9e-9bf4-b2d655b9537a)

Attempted: libinput

Partial log (click to expand)
```
/nix/store/gj4640c2526g9ga4ni6i99swk9r53cn8-libinput-1.10.3/libexec/libinput/libinput-measure-touch-size: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python3"
/nix/store/gj4640c2526g9ga4ni6i99swk9r53cn8-libinput-1.10.3/libexec/libinput/libinput-measure-touchpad-pressure: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python3"
/nix/store/gj4640c2526g9ga4ni6i99swk9r53cn8-libinput-1.10.3/libexec/libinput/libinput-measure-touchpad-tap: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/gj4640c2526g9ga4ni6i99swk9r53cn8-libinput-1.10.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/1vww4j4sdg7v24dsnwcvriqfsdsrylpm-libinput-1.10.3-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vww4j4sdg7v24dsnwcvriqfsdsrylpm-libinput-1.10.3-dev/lib
patching script interpreter paths in /nix/store/1vww4j4sdg7v24dsnwcvriqfsdsrylpm-libinput-1.10.3-dev
checking for references to /build in /nix/store/1vww4j4sdg7v24dsnwcvriqfsdsrylpm-libinput-1.10.3-dev...
/nix/store/gj4640c2526g9ga4ni6i99swk9r53cn8-libinput-1.10.3
```
