From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crispy-doom: init at 5.2
Date: Mon, 06 Aug 2018 07:41:49 +0000
Message-ID: <44536.c410617114@nixpkgs.nixlore.dev>
In-Reply-To: <44536@nixpkgs.nixlore.dev>
References: <44536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44536#issuecomment-410617114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44536&attempt_id=a11f9c9a-0a43-480d-9f05-3486acc6940f)

Attempted: crispyDoom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zzqxvvyvh09j0lbaia57cssdigf7q8cd-crispy-doom-5.2
shrinking /nix/store/zzqxvvyvh09j0lbaia57cssdigf7q8cd-crispy-doom-5.2/bin/crispy-doom-setup
shrinking /nix/store/zzqxvvyvh09j0lbaia57cssdigf7q8cd-crispy-doom-5.2/bin/crispy-server
shrinking /nix/store/zzqxvvyvh09j0lbaia57cssdigf7q8cd-crispy-doom-5.2/bin/crispy-doom
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzqxvvyvh09j0lbaia57cssdigf7q8cd-crispy-doom-5.2/bin
patching script interpreter paths in /nix/store/zzqxvvyvh09j0lbaia57cssdigf7q8cd-crispy-doom-5.2
checking for references to /build in /nix/store/zzqxvvyvh09j0lbaia57cssdigf7q8cd-crispy-doom-5.2...
/nix/store/zzqxvvyvh09j0lbaia57cssdigf7q8cd-crispy-doom-5.2
```
