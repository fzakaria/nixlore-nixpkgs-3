From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zam-plugins: 3.9 -> 3.10
Date: Tue, 20 Feb 2018 15:52:06 +0000
Message-ID: <35130.c367021919@nixpkgs.nixlore.dev>
In-Reply-To: <35130@nixpkgs.nixlore.dev>
References: <35130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35130#issuecomment-367021919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35130&attempt_id=8570935a-6b93-41c9-ba12-03b45c708c99)

Partial log (click to expand)
```
shrinking /nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10/lib/lv2/ZamGateX2.lv2/ZamGateX2_dsp.so
shrinking /nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10/lib/lv2/ZamComp.lv2/ZamComp_dsp.so
shrinking /nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10/lib/lv2/ZamComp.lv2/ZamComp_ui.so
shrinking /nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10/lib/lv2/ZamTube.lv2/ZamTube_ui.so
shrinking /nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10/lib/lv2/ZamTube.lv2/ZamTube_dsp.so
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10/lib  /nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10/bin 
patching script interpreter paths in /nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10
checking for references to /tmp/nix-build-zam-plugins-3.10.drv-0 in /nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10...
/nix/store/dv3y1y6k6v2z14w9xvz1sm6qknprxc4p-zam-plugins-3.10
```
