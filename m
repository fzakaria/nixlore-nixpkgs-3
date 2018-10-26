From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: 1.8.23 -> 1.8.24
Date: Fri, 26 Oct 2018 21:21:11 +0000
Message-ID: <49195.c433546944@nixpkgs.nixlore.dev>
In-Reply-To: <49195@nixpkgs.nixlore.dev>
References: <49195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49195#issuecomment-433546944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49195&attempt_id=a3da5548-d3ba-41e3-8916-1614340e68c7)

Attempted: pcsclite

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gr2dn4ckgspqdgwnf163zlmdxyjc6g5n-pcsclite-1.8.24-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gr2dn4ckgspqdgwnf163zlmdxyjc6g5n-pcsclite-1.8.24-doc
checking for references to /build in /nix/store/gr2dn4ckgspqdgwnf163zlmdxyjc6g5n-pcsclite-1.8.24-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/wc574r4hsjjkw5id0qs7f7if7k3sxhiy-pcsclite-1.8.24-man
gzipping man pages under /nix/store/wc574r4hsjjkw5id0qs7f7if7k3sxhiy-pcsclite-1.8.24-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wc574r4hsjjkw5id0qs7f7if7k3sxhiy-pcsclite-1.8.24-man
checking for references to /build in /nix/store/wc574r4hsjjkw5id0qs7f7if7k3sxhiy-pcsclite-1.8.24-man...
/nix/store/fa61rkk2qzh0fq5gbhy4k39vf98zxxqc-pcsclite-1.8.24-bin
```
