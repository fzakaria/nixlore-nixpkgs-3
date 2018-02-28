From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phraseapp-client: 1.4.5 -> 1.6.0
Date: Wed, 28 Feb 2018 11:32:05 +0000
Message-ID: <35961.c369211835@nixpkgs.nixlore.dev>
In-Reply-To: <35961@nixpkgs.nixlore.dev>
References: <35961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35961#issuecomment-369211835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35961&attempt_id=d0063157-a932-4a3d-bb9a-81d9e7f1e091)

Partial log (click to expand)
```
shrinking /nix/store/ddcb5gnl3vadbwh7jpy8qzhvfmqqmifk-phraseapp-client-1.6.0-bin/bin/phraseapp-client
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddcb5gnl3vadbwh7jpy8qzhvfmqqmifk-phraseapp-client-1.6.0-bin/bin
patching script interpreter paths in /nix/store/ddcb5gnl3vadbwh7jpy8qzhvfmqqmifk-phraseapp-client-1.6.0-bin
checking for references to /build in /nix/store/ddcb5gnl3vadbwh7jpy8qzhvfmqqmifk-phraseapp-client-1.6.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/24v0yby5wjnqggp191k73f5k890fapys-phraseapp-client-1.6.0
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/24v0yby5wjnqggp191k73f5k890fapys-phraseapp-client-1.6.0
checking for references to /build in /nix/store/24v0yby5wjnqggp191k73f5k890fapys-phraseapp-client-1.6.0...
/nix/store/ddcb5gnl3vadbwh7jpy8qzhvfmqqmifk-phraseapp-client-1.6.0-bin
```
