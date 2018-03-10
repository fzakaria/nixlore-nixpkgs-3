From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kore: fix darwin build
Date: Sat, 10 Mar 2018 20:08:36 +0000
Message-ID: <36768.c372061849@nixpkgs.nixlore.dev>
In-Reply-To: <36768@nixpkgs.nixlore.dev>
References: <36768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36768#issuecomment-372061849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36768&attempt_id=c1e8df1c-1a13-4e69-a076-89c6b0f53b26)

Attempted: kore

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash PREFIX=\$\(out\)
mkdir -p /nix/store/321nmp2zzr76fdgw1aqlzkwzbksb9j1g-kore-2.0.0/include/kore
mkdir -p /nix/store/321nmp2zzr76fdgw1aqlzkwzbksb9j1g-kore-2.0.0/bin
install -m 555 kore /nix/store/321nmp2zzr76fdgw1aqlzkwzbksb9j1g-kore-2.0.0/bin/kore
install -m 644 includes/*.h /nix/store/321nmp2zzr76fdgw1aqlzkwzbksb9j1g-kore-2.0.0/include/kore
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/321nmp2zzr76fdgw1aqlzkwzbksb9j1g-kore-2.0.0/bin
patching script interpreter paths in /nix/store/321nmp2zzr76fdgw1aqlzkwzbksb9j1g-kore-2.0.0
/nix/store/321nmp2zzr76fdgw1aqlzkwzbksb9j1g-kore-2.0.0
```
