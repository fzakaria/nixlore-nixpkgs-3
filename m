From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] act: init at 0.1.3
Date: Tue, 15 Oct 2019 12:42:59 +0000
Message-ID: <70615.c542192238@nixpkgs.nixlore.dev>
In-Reply-To: <70615@nixpkgs.nixlore.dev>
References: <70615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70615#issuecomment-542192238
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error on reviewing:
```
hash mismatch in fixed-output derivation '/nix/store/anr7nkf60q3wjj2mjxn4cfidaw2b3skv-act-0.1.3-go-modules':
  wanted: sha256:0g7j9ysvsh7k8sg5nkxmkqnsa0xl824hynfg6cbmdydmb4lvv9rq
  got:    sha256:1c8bx9jb14f70aihnjbzk1js110s9r4nkdfps27kphn65bw2pxn0
cannot build derivation '/nix/store/ny7rk6ckqbrj04p3lqjcyapa9hir2rqd-act-0.1.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lgws18r6l3hm64zjsky8kaqq5jimgcb9-env.drv': 1 dependencies couldn't be built
```
