From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1_0: 1.1.0h -> 1.1.0i
Date: Wed, 15 Aug 2018 20:04:49 +0000
Message-ID: <45080.c413318554@nixpkgs.nixlore.dev>
In-Reply-To: <45080@nixpkgs.nixlore.dev>
References: <45080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45080#issuecomment-413318554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45080&attempt_id=b224a37f-b9e7-47e5-8efb-95e8b740fca7)

Attempted: openssl_1_1_0

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/r5h77c43fgjzasmdbiqqh4g2p8f7msc1-openssl-1.1.0i
checking for references to /build in /nix/store/r5h77c43fgjzasmdbiqqh4g2p8f7msc1-openssl-1.1.0i...
shrinking RPATHs of ELF executables and libraries in /nix/store/hmbz9id8vvcbk4aa0iivgkz37bx8hcih-openssl-1.1.0i-man
gzipping man pages under /nix/store/hmbz9id8vvcbk4aa0iivgkz37bx8hcih-openssl-1.1.0i-man/share/man/
patching script interpreter paths in /nix/store/hmbz9id8vvcbk4aa0iivgkz37bx8hcih-openssl-1.1.0i-man
checking for references to /build in /nix/store/hmbz9id8vvcbk4aa0iivgkz37bx8hcih-openssl-1.1.0i-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/vnl7ps9qapkyydd4si94xv109r7rsyr1-openssl-1.1.0i-debug
patching script interpreter paths in /nix/store/vnl7ps9qapkyydd4si94xv109r7rsyr1-openssl-1.1.0i-debug
checking for references to /build in /nix/store/vnl7ps9qapkyydd4si94xv109r7rsyr1-openssl-1.1.0i-debug...
/nix/store/mk115sq2anarmsmjci73mrfjbfc79a3b-openssl-1.1.0i-bin
```
