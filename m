From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] form: init at 4.2.0
Date: Tue, 22 May 2018 17:40:21 +0000
Message-ID: <40693.c391078350@nixpkgs.nixlore.dev>
In-Reply-To: <40693@nixpkgs.nixlore.dev>
References: <40693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40693#issuecomment-391078350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40693&attempt_id=a3533e07-69d2-4737-8b19-93a5baee6819)

Attempted: form

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1dn5mlrblry3aq6x7nf9mynrlnxzlvya-form-4.2.0
shrinking /nix/store/1dn5mlrblry3aq6x7nf9mynrlnxzlvya-form-4.2.0/bin/tform
shrinking /nix/store/1dn5mlrblry3aq6x7nf9mynrlnxzlvya-form-4.2.0/bin/form
gzipping man pages under /nix/store/1dn5mlrblry3aq6x7nf9mynrlnxzlvya-form-4.2.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dn5mlrblry3aq6x7nf9mynrlnxzlvya-form-4.2.0/bin
patching script interpreter paths in /nix/store/1dn5mlrblry3aq6x7nf9mynrlnxzlvya-form-4.2.0
checking for references to /build in /nix/store/1dn5mlrblry3aq6x7nf9mynrlnxzlvya-form-4.2.0...
/nix/store/1dn5mlrblry3aq6x7nf9mynrlnxzlvya-form-4.2.0
```
