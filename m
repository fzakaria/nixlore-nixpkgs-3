From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin: don't include cf-private in framework dependencies
Date: Tue, 06 Nov 2018 18:22:18 +0000
Message-ID: <49768.c436355736@nixpkgs.nixlore.dev>
In-Reply-To: <49768@nixpkgs.nixlore.dev>
References: <49768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49768#issuecomment-436355736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49768&attempt_id=f932d39a-a4ea-4a1a-83c3-2abd0476b59e)

Attempted: SDL, SDL2, atomicparsley, emacs, vim, xorg.xorgserver

The following builds were skipped because they don't evaluate on x86_64-linux: contacts, pinentry_mac, quartz-wm, xquartz

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/l9k4dhdipc4zxmn2xqki97jidwvmk4jq-SDL2-2.0.9-dev
/nix/store/l9k4dhdipc4zxmn2xqki97jidwvmk4jq-SDL2-2.0.9-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l9k4dhdipc4zxmn2xqki97jidwvmk4jq-SDL2-2.0.9-dev...
copying path '/nix/store/4vcdiljhrsnl73yabsn56n0nprxf6g20-emacs-26.1' from 'https://cache.nixos.org'...
/nix/store/w6ayvanz3bjnydyqsnmdpgckq5a5hqz4-SDL-1.2.15
/nix/store/jlif2032zlf3r79a3fdrmgp3cqb16fqn-SDL2-2.0.9
/nix/store/n2j1k002bvvj1vkzm1aapjxad61aaspr-atomicparsley-0.9.6
/nix/store/4vcdiljhrsnl73yabsn56n0nprxf6g20-emacs-26.1
/nix/store/2p3nfi1xhiy4l3j6mw01zpyy5qjjvw7i-vim-8.1.0490
/nix/store/rx98jlf1vp4hmlpgjvpwqjcsnijz8nsg-xorg-server-1.19.6
```
