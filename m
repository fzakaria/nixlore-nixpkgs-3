From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 6.38 -> 7.0
Date: Fri, 09 Nov 2018 22:30:47 +0000
Message-ID: <50078.c437515398@nixpkgs.nixlore.dev>
In-Reply-To: <50078@nixpkgs.nixlore.dev>
References: <50078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50078#issuecomment-437515398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50078&attempt_id=8798dc8c-af7b-472f-b68c-ae2aba3db20a)

Attempted: ipset

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0
shrinking /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0/lib/libipset.so.13.0.0
shrinking /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0/sbin/ipset
gzipping man pages under /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0/lib  /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0/sbin
patching script interpreter paths in /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0
checking for references to /build in /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0...
moving /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0/sbin/* to /nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0/bin
/nix/store/jjdnf3jln6kvhlppr5s045nkjvn8d158-ipset-7.0
```
