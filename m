From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird2: 2.0.1 -> 2.0.2
Date: Sun, 25 Mar 2018 17:03:20 +0000
Message-ID: <37774.c375985909@nixpkgs.nixlore.dev>
In-Reply-To: <37774@nixpkgs.nixlore.dev>
References: <37774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37774#issuecomment-375985909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37774&attempt_id=e0302b9d-06ca-49df-9410-75e2444570f7)

Attempted: bird2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2
shrinking /nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2/sbin/bird
shrinking /nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2/sbin/birdcl
shrinking /nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2/sbin/birdc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2/sbin
patching script interpreter paths in /nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2
checking for references to /build in /nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2...
moving /nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2/sbin/* to /nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2/bin
/nix/store/b6040kgjb2ndh4sznwnd30inslcf0ngi-bird-2.0.2
```
