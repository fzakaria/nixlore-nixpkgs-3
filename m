From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Wed, 31 Oct 2018 15:30:34 +0000
Message-ID: <49158.c434732628@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-434732628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=571735e0-60de-4136-971c-7e46012fc1cc)

Attempted: python2.pkgs.aioh2, python3.pkgs.aioh2, python3.pkgs.aiohttp-remotes, python2.pkgs.priority, python3.pkgs.priority, doh-proxy

Partial log (click to expand)
```
wrapping `/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/bin/doh-httpproxy'...
wrapping `/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/bin/doh-client'...
wrapping `/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/bin/doh-stub'...
wrapping `/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/bin/doh-proxy'...
/nix/store/a9waqkbgppv00riz2jwb40njmrmhw5vm-python2.7-aioh2-0.2.2
/nix/store/05nj60mv1qkpbhpf9xs3iaz8dpky1dwj-python3.6-aioh2-0.2.2
/nix/store/xbz7l7zbgzabqr5nzgc6xfxadv2371wy-python3.6-aiohttp_remotes-0.1.2
/nix/store/31b3rdh9rzzp1kqxkbh0a882wr9p1d7q-python2.7-priority-1.3.0
/nix/store/9lzfbxbzm74w5axxchpl8yk9skg40lf3-python3.6-priority-1.3.0
/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8
```
