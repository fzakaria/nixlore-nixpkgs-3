From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geis: fix python programs
Date: Sat, 20 Jan 2018 15:53:22 +0000
Message-ID: <34036.r90307007@nixpkgs.nixlore.dev>
In-Reply-To: <34036@nixpkgs.nixlore.dev>
References: <34036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34036#pullrequestreview-90307007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
shrinking /nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17/lib/python3.6/site-packages/_geis_bindings.so
shrinking /nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17/bin/.geistest-wrapped
gzipping man pages under /nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17/lib  /nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17/bin 
patching script interpreter paths in /nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17
/nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17/bin/.geisview-wrapped: interpreter directive changed from "/usr/bin/python3" to "/nix/store/53dyjh7xjhnbibqllr7j27lk2h98n7j7-python3-3.6.4/bin/python3"
/nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17/bin/.pygeis-wrapped: interpreter directive changed from "/usr/bin/python3" to "/nix/store/53dyjh7xjhnbibqllr7j27lk2h98n7j7-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-geis-2.2.17.drv-0 in /nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17...
/nix/store/fwavwag77a2526316xldjxq62vvrnyl3-geis-2.2.17
```
