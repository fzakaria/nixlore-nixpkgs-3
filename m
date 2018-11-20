From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: security updates
Date: Tue, 20 Nov 2018 17:10:41 +0000
Message-ID: <50846.c440352336@nixpkgs.nixlore.dev>
In-Reply-To: <50846@nixpkgs.nixlore.dev>
References: <50846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50846#issuecomment-440352336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50846&attempt_id=cb7f9419-d112-43a0-8b5c-a6d5187db168)

Attempted: openssl, openssl_1_1

Partial log (click to expand)
```
checking for references to /build/ in /nix/store/g0zag49vk1yrd5fxy93fjbsgx159bhl7-openssl-1.1.1a...
shrinking RPATHs of ELF executables and libraries in /nix/store/qbfvnlg8hxpdjbx3pm7npnzpkxrb07d9-openssl-1.1.1a-man
gzipping man pages under /nix/store/qbfvnlg8hxpdjbx3pm7npnzpkxrb07d9-openssl-1.1.1a-man/share/man/
patching script interpreter paths in /nix/store/qbfvnlg8hxpdjbx3pm7npnzpkxrb07d9-openssl-1.1.1a-man
checking for references to /build/ in /nix/store/qbfvnlg8hxpdjbx3pm7npnzpkxrb07d9-openssl-1.1.1a-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/vgm30mxa6mdxxmy447kdlhbdiq9h8rhh-openssl-1.1.1a-debug
patching script interpreter paths in /nix/store/vgm30mxa6mdxxmy447kdlhbdiq9h8rhh-openssl-1.1.1a-debug
checking for references to /build/ in /nix/store/vgm30mxa6mdxxmy447kdlhbdiq9h8rhh-openssl-1.1.1a-debug...
/nix/store/0r9ivn88ksi56llj1qrrw36qknvf6wrr-openssl-1.0.2q-bin
/nix/store/ind0yfsspbf6a780451yq0dcd4gylcjp-openssl-1.1.1a-bin
```
