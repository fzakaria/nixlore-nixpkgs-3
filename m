From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Mon, 29 Oct 2018 12:54:19 +0000
Message-ID: <49158.c433898964@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-433898964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=7aa87b53-7d85-4365-aec8-02e0ceb4af6f)

Attempted: python2.pkgs.aioh2, python3.pkgs.aioh2, python3.pkgs.aiohttp-remotes, python2.pkgs.priority, python3.pkgs.priority, doh-proxy

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.aiohttp-remotes

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzhkanwyay242pq2ka1rsi95qlz255z7-python2.7-aioh2-0.2.2/lib
patching script interpreter paths in /nix/store/pzhkanwyay242pq2ka1rsi95qlz255z7-python2.7-aioh2-0.2.2
checking for references to /build in /nix/store/pzhkanwyay242pq2ka1rsi95qlz255z7-python2.7-aioh2-0.2.2...
/nix/store/pzhkanwyay242pq2ka1rsi95qlz255z7-python2.7-aioh2-0.2.2
/nix/store/1ij5shfiz6zcss3hqg7fb8ik84hx6gb1-python3.6-aioh2-0.2.2
/nix/store/bniaz7p5hpkpg0v3fijsrfjnca6ayrqb-python3.6-aiohttp_remotes-0.1.2
/nix/store/gwxjm3nkhkz8wl8ayrcz2m7fpsq4y2vi-python2.7-priority-1.3.0
/nix/store/cn61zrym36jdxnwy03mmiq1lr9psyqjj-python3.6-priority-1.3.0
/nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8
```
