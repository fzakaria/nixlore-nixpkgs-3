From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Mon, 27 Aug 2018 13:26:10 +0000
Message-ID: <45432.c416225795@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416225795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=8c167a41-2001-44b0-a536-232e92cbc38d)

Attempted: texlive.bin.core

Partial log (click to expand)
```
/nix/store/zakaclix79j4x0nd81636gsx9pk54p7q-texlive-bin-2018/bin/sjislatex: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zakaclix79j4x0nd81636gsx9pk54p7q-texlive-bin-2018/bin/mktextfm: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zakaclix79j4x0nd81636gsx9pk54p7q-texlive-bin-2018/bin/mktexpk: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zakaclix79j4x0nd81636gsx9pk54p7q-texlive-bin-2018/bin/mktexlsr: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zakaclix79j4x0nd81636gsx9pk54p7q-texlive-bin-2018/bin/cefslatex: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zakaclix79j4x0nd81636gsx9pk54p7q-texlive-bin-2018...
shrinking RPATHs of ELF executables and libraries in /nix/store/qifghc0f2zf3ym8f6x8yqad9n2yis4c3-texlive-bin-2018-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qifghc0f2zf3ym8f6x8yqad9n2yis4c3-texlive-bin-2018-doc
checking for references to /build in /nix/store/qifghc0f2zf3ym8f6x8yqad9n2yis4c3-texlive-bin-2018-doc...
```
