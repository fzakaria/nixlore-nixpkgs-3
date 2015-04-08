From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby Bundix does not build on HEAD (maybe non-deterministic build?)
Date: Wed, 08 Apr 2015 14:02:43 +0000
Message-ID: <7171.c90926059@nixpkgs.nixlore.dev>
In-Reply-To: <7171@nixpkgs.nixlore.dev>
References: <7171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7171#issuecomment-90926059
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My installation command was wrong. I had

```
nix-shell -I . -p bundix --pure
```

when I should have had

```
nix-shell -I nixpkgs=. -p bundix --pure
```
