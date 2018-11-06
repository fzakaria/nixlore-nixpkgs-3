From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin: don't include cf-private in framework dependencies
Date: Tue, 06 Nov 2018 18:45:31 +0000
Message-ID: <49768.c436363677@nixpkgs.nixlore.dev>
In-Reply-To: <49768@nixpkgs.nixlore.dev>
References: <49768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49768#issuecomment-436363677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49768&attempt_id=cf2312de-5095-419e-bccb-7ef56d1de55c)

Attempted: SDL, SDL2, atomicparsley, contacts, emacs, pinentry_mac, quartz-wm, vim, xorg.xorgserver, xquartz

Partial log (click to expand)
```
/nix/store/8fyy3q8w783n63k8q2kxs5hb73p3lzyn-SDL-1.2.15
/nix/store/d01ir5w0as1xc29zskgx0hrzlr4izwvb-SDL2-2.0.9
/nix/store/n3vmdnxpla19ljl7h33g13hvnlqwqlww-atomicparsley-0.9.6
/nix/store/3b58rj8srw94gqfx4lcjsrmv18vy8v97-contacts-1.1a-3
/nix/store/932r74r2m5yav4177bkl3nq69gj8jvfk-emacs-26.1
/nix/store/2ip8n4f0r8rxaylq0ca4z21l7dlml948-pinentry-mac-0.9.4
/nix/store/mnk9mx5s2p5rdrlzi4zmy9vvk5078znh-quartz-wm-1.3.1
/nix/store/31h560p5ia8wv2lkp026lar8mpkdbm21-vim-8.1.0490
/nix/store/03v0g1mw6fjzc9vwamdi86a00ipiy801-xorg-server-1.18.4
/nix/store/vf77j4vimcdg2vz5rjcsz45czm1gvg4i-xquartz-1.18.4
```
