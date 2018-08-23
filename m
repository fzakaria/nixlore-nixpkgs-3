From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: fix build by upgrading openssl
Date: Thu, 23 Aug 2018 21:18:10 +0000
Message-ID: <45513.c415574213@nixpkgs.nixlore.dev>
In-Reply-To: <45513@nixpkgs.nixlore.dev>
References: <45513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45513#issuecomment-415574213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45513&attempt_id=450e7896-1854-4b94-942d-3f395cd13807)

Attempted: tor

Partial log (click to expand)
```
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/84vfwc75jniyh6vpgk8smsh13rmlbp71-tor-0.3.3.9/bin
patching script interpreter paths in /nix/store/84vfwc75jniyh6vpgk8smsh13rmlbp71-tor-0.3.3.9
/nix/store/84vfwc75jniyh6vpgk8smsh13rmlbp71-tor-0.3.3.9/bin/torify: interpreter directive changed from " /bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/84vfwc75jniyh6vpgk8smsh13rmlbp71-tor-0.3.3.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/53zahqrw7hvfn2w74q716b6mq8mkwqva-tor-0.3.3.9-geoip
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/53zahqrw7hvfn2w74q716b6mq8mkwqva-tor-0.3.3.9-geoip
checking for references to /build in /nix/store/53zahqrw7hvfn2w74q716b6mq8mkwqva-tor-0.3.3.9-geoip...
/nix/store/84vfwc75jniyh6vpgk8smsh13rmlbp71-tor-0.3.3.9
```
