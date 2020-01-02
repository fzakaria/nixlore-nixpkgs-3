From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: init at v0.1.4
Date: Thu, 02 Jan 2020 14:41:26 +0000
Message-ID: <76825.r337687056@nixpkgs.nixlore.dev>
In-Reply-To: <76825@nixpkgs.nixlore.dev>
References: <76825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76825#pullrequestreview-337687056
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Having a hash mismatch for modules.

```
hash mismatch in fixed-output derivation '/nix/store/5ahiq2snwf8wgv3j5mw1f0m57rsax2ch-corerad-0.1.1-go-modules':
  wanted: sha256:036b0cqj9ssmcjdvrxvibzchdc3cyxbj868fyv5z81b53xlqn3np
  got:    sha256:0cfjsiiiff0k1v5j837s4jbp02snqrmv08grm69b3wjhr4145886
cannot build derivation '/nix/store/yniqxhhh3wjh32ig0960brxrkwjfk1la-corerad-0.1.1.drv': 1 dependencies couldn't be built
```
