From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] povray: 3.7.0.4 -> 3.7.0.7
Date: Wed, 28 Feb 2018 12:49:04 +0000
Message-ID: <35973.c369229323@nixpkgs.nixlore.dev>
In-Reply-To: <35973@nixpkgs.nixlore.dev>
References: <35973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35973#issuecomment-369229323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35973&attempt_id=0245ba64-b597-4e12-bd4b-ecb0c3e31639)

Partial log (click to expand)
```
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fp0rg2cv6zyliwqk0n60l5xf6baxzavq-povray-3.7.0.7/bin
patching script interpreter paths in /nix/store/fp0rg2cv6zyliwqk0n60l5xf6baxzavq-povray-3.7.0.7
/nix/store/fp0rg2cv6zyliwqk0n60l5xf6baxzavq-povray-3.7.0.7/share/povray-3.7/scripts/allanim.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
/nix/store/fp0rg2cv6zyliwqk0n60l5xf6baxzavq-povray-3.7.0.7/share/povray-3.7/scripts/allscene.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
/nix/store/fp0rg2cv6zyliwqk0n60l5xf6baxzavq-povray-3.7.0.7/share/povray-3.7/scripts/portfolio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
/nix/store/fp0rg2cv6zyliwqk0n60l5xf6baxzavq-povray-3.7.0.7/share/povray-3.7/scripts/render_anim.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
/nix/store/fp0rg2cv6zyliwqk0n60l5xf6baxzavq-povray-3.7.0.7/share/povray-3.7/scripts/render_scene.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/fp0rg2cv6zyliwqk0n60l5xf6baxzavq-povray-3.7.0.7...
/nix/store/fp0rg2cv6zyliwqk0n60l5xf6baxzavq-povray-3.7.0.7
```
