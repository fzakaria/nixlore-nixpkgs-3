From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioconsole: init at 0.1.7
Date: Sun, 11 Feb 2018 17:43:31 +0000
Message-ID: <34853.c364771100@nixpkgs.nixlore.dev>
In-Reply-To: <34853@nixpkgs.nixlore.dev>
References: <34853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34853#issuecomment-364771100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34853&attempt_id=35bad2af-b9e7-46ab-b6ee-70aa99d4116c)

Partial log (click to expand)
```
/build/aioconsole-0.1.7
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1qalwycvlwafp5aqf7r2g5ywwvlsjwvq-python3.6-aioconsole-0.1.7
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1qalwycvlwafp5aqf7r2g5ywwvlsjwvq-python3.6-aioconsole-0.1.7/lib  /nix/store/1qalwycvlwafp5aqf7r2g5ywwvlsjwvq-python3.6-aioconsole-0.1.7/bin
patching script interpreter paths in /nix/store/1qalwycvlwafp5aqf7r2g5ywwvlsjwvq-python3.6-aioconsole-0.1.7
checking for references to /build in /nix/store/1qalwycvlwafp5aqf7r2g5ywwvlsjwvq-python3.6-aioconsole-0.1.7...
wrapping `/nix/store/1qalwycvlwafp5aqf7r2g5ywwvlsjwvq-python3.6-aioconsole-0.1.7/bin/apython'...
/nix/store/rlvwdx0l2zm5s8cjirci1mi8sh362ckk-python2.7-aioconsole-0.1.7
/nix/store/1qalwycvlwafp5aqf7r2g5ywwvlsjwvq-python3.6-aioconsole-0.1.7
```
