From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.1.6 -> 6.1.7
Date: Sun, 01 Apr 2018 05:24:13 +0000
Message-ID: <38282.c377755332@nixpkgs.nixlore.dev>
In-Reply-To: <38282@nixpkgs.nixlore.dev>
References: <38282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38282#issuecomment-377755332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38282&attempt_id=432c0d94-ada6-473b-b66a-8583f232b8a4)

Attempted: seafile-client

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xvvbjlpva8aihjhrwq3ygpqphbk99lh1-seafile-client-6.1.7
shrinking /nix/store/xvvbjlpva8aihjhrwq3ygpqphbk99lh1-seafile-client-6.1.7/bin/.seafile-applet-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvvbjlpva8aihjhrwq3ygpqphbk99lh1-seafile-client-6.1.7/bin
patching script interpreter paths in /nix/store/xvvbjlpva8aihjhrwq3ygpqphbk99lh1-seafile-client-6.1.7
checking for references to /build in /nix/store/xvvbjlpva8aihjhrwq3ygpqphbk99lh1-seafile-client-6.1.7...
postPatchMkspecs
postPatchMkspecs
/nix/store/xvvbjlpva8aihjhrwq3ygpqphbk99lh1-seafile-client-6.1.7
```
