From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] gnome3.gdm: fix CVE-2018-14424
Date: Fri, 17 Aug 2018 07:49:06 +0000
Message-ID: <45208.c413786735@nixpkgs.nixlore.dev>
In-Reply-To: <45208@nixpkgs.nixlore.dev>
References: <45208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45208#issuecomment-413786735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45208&attempt_id=6c521343-6572-48c6-a7a8-aa1f038920a0)

Attempted: gnome3.gdm

Partial log (click to expand)
```
shrinking /nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/sbin/gdm
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/lib  /nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/libexec  /nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/bin  /nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/sbin
patching script interpreter paths in /nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1
/nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/etc/gdm/PreSession/Default: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/etc/gdm/PostLogin/Default.sample: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/etc/gdm/PostSession/Default: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/etc/gdm/Init/Default: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1...
moving /nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/sbin/* to /nix/store/arqbzf0vlcpvqnjzp5bcb28c5iv2jf9q-gdm-3.26.2.1/bin
```
