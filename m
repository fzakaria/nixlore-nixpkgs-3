From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Tue, 30 Oct 2018 12:24:29 +0000
Message-ID: <49158.c434279797@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-434279797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=51749c6e-924f-4216-b399-1d0762520ab3)

Attempted: python2.pkgs.aioh2, python3.pkgs.aioh2, python3.pkgs.aiohttp-remotes, python2.pkgs.priority, python3.pkgs.priority, doh-proxy

Partial log (click to expand)
```
wrapping `/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/bin/doh-httpproxy'...
wrapping `/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/bin/doh-proxy'...
wrapping `/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/bin/doh-stub'...
wrapping `/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8/bin/doh-client'...
/nix/store/a9waqkbgppv00riz2jwb40njmrmhw5vm-python2.7-aioh2-0.2.2
/nix/store/05nj60mv1qkpbhpf9xs3iaz8dpky1dwj-python3.6-aioh2-0.2.2
/nix/store/qls43k40mib56rbxlmhyp95m0l7naa0i-python3.6-aiohttp_remotes-0.1.2
/nix/store/31b3rdh9rzzp1kqxkbh0a882wr9p1d7q-python2.7-priority-1.3.0
/nix/store/9lzfbxbzm74w5axxchpl8yk9skg40lf3-python3.6-priority-1.3.0
/nix/store/acgl7f5jjxkhjs5pzk7mw8rd413h3dgy-doh-proxy-0.0.8
```
