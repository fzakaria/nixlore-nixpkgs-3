From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Mon, 18 Dec 2017 20:11:23 +0000
Message-ID: <32516.c352544188@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352544188
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused, what's wrong with the pinned `nixpkgs`? What error did you get running:

```
nix-build --attr connect.mainnetWallet -o connect-to-mainnet release.nix
```
