From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatrace: 0.12 -> 0.13
Date: Wed, 28 Mar 2018 14:16:41 +0000
Message-ID: <37999.c376902841@nixpkgs.nixlore.dev>
In-Reply-To: <37999@nixpkgs.nixlore.dev>
References: <37999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37999#issuecomment-376902841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37999&attempt_id=8677145a-8f24-4520-a67c-8cca23e5597d)

Attempted: fatrace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13
shrinking /nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13/sbin/fatrace
gzipping man pages under /nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13/sbin
patching script interpreter paths in /nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13
/nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13/sbin/power-usage-report: interpreter directive changed from "/usr/bin/python3" to "/nix/store/azw9ys2m2fpfzf730xjcxja890gpyp58-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13...
moving /nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13/sbin/* to /nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13/bin
/nix/store/6qkvyq8dkw4g27id4gz509wixsvz5786-fatrace-0.13
```
