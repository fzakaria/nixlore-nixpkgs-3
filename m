From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.10.2 -> 2.11.1
Date: Fri, 30 Mar 2018 19:22:35 +0000
Message-ID: <38146.c377601902@nixpkgs.nixlore.dev>
In-Reply-To: <38146@nixpkgs.nixlore.dev>
References: <38146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38146#issuecomment-377601902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38146&attempt_id=05fb7398-fb0b-4459-9fe3-91f2cf7126b9)

Attempted: newsboat

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sijgq2a38x45ada8xzl69s7c6lsiar3c-newsboat-2.11.1/bin
patching script interpreter paths in /nix/store/sijgq2a38x45ada8xzl69s7c6lsiar3c-newsboat-2.11.1
/nix/store/sijgq2a38x45ada8xzl69s7c6lsiar3c-newsboat-2.11.1/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/sijgq2a38x45ada8xzl69s7c6lsiar3c-newsboat-2.11.1/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/sijgq2a38x45ada8xzl69s7c6lsiar3c-newsboat-2.11.1/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/sijgq2a38x45ada8xzl69s7c6lsiar3c-newsboat-2.11.1/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/sijgq2a38x45ada8xzl69s7c6lsiar3c-newsboat-2.11.1/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/sijgq2a38x45ada8xzl69s7c6lsiar3c-newsboat-2.11.1...
/nix/store/sijgq2a38x45ada8xzl69s7c6lsiar3c-newsboat-2.11.1
```
