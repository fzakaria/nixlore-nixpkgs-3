From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.2.33.2 -> 2.2.34
Date: Sat, 03 Mar 2018 13:18:37 +0000
Message-ID: <36244.c370146962@nixpkgs.nixlore.dev>
In-Reply-To: <36244@nixpkgs.nixlore.dev>
References: <36244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36244#issuecomment-370146962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36244&attempt_id=5bc14d20-819b-4f11-9a19-b24f811eda8b)

Partial log (click to expand)
```
shrinking /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/lib/dovecot/lib11_imap_quota_plugin.so
shrinking /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/bin/doveadm
shrinking /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/bin/doveconf
gzipping man pages under /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/share/man/
stripping (with flags -S) in /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/lib  /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/libexec  /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/bin  /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/sbin
patching script interpreter paths in /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34
/nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7b94zsymp6g5rzp2pgwhpkw0idjg52x5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34...
moving /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/sbin/* to /nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34/bin
/nix/store/lrrim81ab87i3n86nalmcyk7r8agj7az-dovecot-2.2.34
```
