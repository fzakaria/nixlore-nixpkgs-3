From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: use canonical src url
Date: Mon, 11 Jun 2018 23:12:16 +0000
Message-ID: <41869.c396415406@nixpkgs.nixlore.dev>
In-Reply-To: <41869@nixpkgs.nixlore.dev>
References: <41869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41869#issuecomment-396415406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41869&attempt_id=8b887447-9d9f-4b5c-94ef-425039d491e9)

Attempted: pcsclite

Partial log (click to expand)
```
shrinking /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/lib/libpcscspy.so.0.0.0
shrinking /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/lib/libpcsclite.so.1.0.0
shrinking /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/sbin/pcscd
gzipping man pages under /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/lib  /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/bin  /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/sbin
patching script interpreter paths in /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23
/nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/bin/pcsc-spy: interpreter directive changed from " /usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23...
moving /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/sbin/* to /nix/store/9s7jds3gaf0nb5jyb0iii57m4v2q0jf8-pcsclite-1.8.23/bin
```
