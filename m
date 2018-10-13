From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix evaluation with `allowAliases = false`
Date: Sat, 13 Oct 2018 23:35:17 +0000
Message-ID: <48339.c429583855@nixpkgs.nixlore.dev>
In-Reply-To: <48339@nixpkgs.nixlore.dev>
References: <48339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48339#issuecomment-429583855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48339&attempt_id=db883579-1829-485d-9320-f1aba164470e)

Attempted: haskellPackages.futhark

The following builds were skipped because they don't evaluate on aarch64-linux: soulseekqt

Partial log (click to expand)
```
cannot build derivation '/nix/store/3fzzc1yibapgii2rp1cng0hx8sqpaam7-tls-1.4.1.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/g34pdwk8m8bryxqcz2s67bn14jpijc3m-conduit-extra-1.3.0.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/4pshqfj6anprvczyv4h1msixix7nxfqi-connection-0.2.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/8sqq7i07yzblk23ggvk243vwvf4wkryd-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/5r1yhbqdkmknp0hhj1xkm6yc8lr4jy94-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/miyha9zkvz2smwshls576b7qyk8y5q6z-xml-conduit-1.8.0.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/2l17ardlx43yncpgl2f0ripi7zyzbpaf-hpack-0.28.2.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/rhgl08l6p6hid4ax10mmd55v7hwbxxhj-markdown-0.1.17.4.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/5fw0fy5h77hmh4vvziqhipad7icfk3mj-futhark-0.6.2.drv': 34 dependencies couldn't be built
error: build of '/nix/store/5fw0fy5h77hmh4vvziqhipad7icfk3mj-futhark-0.6.2.drv' failed
```
