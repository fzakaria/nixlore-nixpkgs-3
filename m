From: "yazgoo" <yazgoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg build fails on mac os x
Date: Fri, 07 Jun 2019 07:16:57 +0000
Message-ID: <60313.c499783698@nixpkgs.nixlore.dev>
In-Reply-To: <60313@nixpkgs.nixlore.dev>
References: <60313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60313#issuecomment-499783698
X-GitHub-Login: yazgoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here (seeing this again)
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(<redacted>): `"nixpkgs-19.09pre181045.61f0936d1cd"`
 - nixpkgs: `/Users/<redacted>/.nix-defexpr/channels/nixpkgs`

```
