From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.12 -> 14.29.17
Date: Thu, 12 Jul 2018 19:46:06 +0000
Message-ID: <43429.c404628984@nixpkgs.nixlore.dev>
In-Reply-To: <43429@nixpkgs.nixlore.dev>
References: <43429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43429#issuecomment-404628984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43429&attempt_id=04dba07c-0de2-4eea-b38d-d2fa4954ab68)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/69jaxn3v9a3858d5m3lbmcg0li05s3g8-jmol-14.29.17/share/jsmol/validation.htm  
  inflating: /nix/store/69jaxn3v9a3858d5m3lbmcg0li05s3g8-jmol-14.29.17/share/jsmol/vibrate.htm  
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/69jaxn3v9a3858d5m3lbmcg0li05s3g8-jmol-14.29.17
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/69jaxn3v9a3858d5m3lbmcg0li05s3g8-jmol-14.29.17/bin 
patching script interpreter paths in /nix/store/69jaxn3v9a3858d5m3lbmcg0li05s3g8-jmol-14.29.17
/nix/store/69jaxn3v9a3858d5m3lbmcg0li05s3g8-jmol-14.29.17/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/69jaxn3v9a3858d5m3lbmcg0li05s3g8-jmol-14.29.17/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-jmol-14.29.17.drv-0 in /nix/store/69jaxn3v9a3858d5m3lbmcg0li05s3g8-jmol-14.29.17...
```
