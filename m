From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Wed, 01 Aug 2018 13:53:27 +0000
Message-ID: <43992.c409582409@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-409582409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43992&attempt_id=a4b5a43a-64a0-4f3a-96e1-c7237d52cdba)

Attempted: gnome3.gdm, gnome3.gnome-session, gnome3.gpaste

Partial log (click to expand)
```
shrinking /nix/store/l7k4ga5yl7rlz56pq5jqwmcwx4mlgzqm-gpaste-3.28.2/bin/.gpaste-client-wrapped
shrinking /nix/store/l7k4ga5yl7rlz56pq5jqwmcwx4mlgzqm-gpaste-3.28.2/lib/libgpaste.so.11.0.1
gzipping man pages under /nix/store/l7k4ga5yl7rlz56pq5jqwmcwx4mlgzqm-gpaste-3.28.2/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7k4ga5yl7rlz56pq5jqwmcwx4mlgzqm-gpaste-3.28.2/lib  /nix/store/l7k4ga5yl7rlz56pq5jqwmcwx4mlgzqm-gpaste-3.28.2/libexec  /nix/store/l7k4ga5yl7rlz56pq5jqwmcwx4mlgzqm-gpaste-3.28.2/bin
patching script interpreter paths in /nix/store/l7k4ga5yl7rlz56pq5jqwmcwx4mlgzqm-gpaste-3.28.2
checking for references to /build in /nix/store/l7k4ga5yl7rlz56pq5jqwmcwx4mlgzqm-gpaste-3.28.2...
/nix/store/4s1gxj7w2sfz6vzrb5vrmammmziq3a7g-gdm-3.28.2
/nix/store/3zbsxhgs04fyymjyxaffg18cpfmlldr4-gnome-session-3.28.1
/nix/store/l7k4ga5yl7rlz56pq5jqwmcwx4mlgzqm-gpaste-3.28.2
```
