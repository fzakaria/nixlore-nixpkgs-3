From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.3.0 -> 5.3.1
Date: Wed, 23 May 2018 01:19:51 +0000
Message-ID: <40948.c391190029@nixpkgs.nixlore.dev>
In-Reply-To: <40948@nixpkgs.nixlore.dev>
References: <40948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40948#issuecomment-391190029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40948&attempt_id=06ac1650-1974-462a-85d4-2793337cc0f7)

Attempted: whois

Partial log (click to expand)
```
install -m 0644 whois.conf.5 /nix/store/zw919iq17c3gjzl1fjqlc36n2r283mj6-whois-5.3.1/share/man/man5/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zw919iq17c3gjzl1fjqlc36n2r283mj6-whois-5.3.1
shrinking /nix/store/zw919iq17c3gjzl1fjqlc36n2r283mj6-whois-5.3.1/bin/whois
gzipping man pages under /nix/store/zw919iq17c3gjzl1fjqlc36n2r283mj6-whois-5.3.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zw919iq17c3gjzl1fjqlc36n2r283mj6-whois-5.3.1/bin
patching script interpreter paths in /nix/store/zw919iq17c3gjzl1fjqlc36n2r283mj6-whois-5.3.1
checking for references to /build in /nix/store/zw919iq17c3gjzl1fjqlc36n2r283mj6-whois-5.3.1...
/nix/store/zw919iq17c3gjzl1fjqlc36n2r283mj6-whois-5.3.1
```
