From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac causes `nix-store --optimise` to fail
Date: Sat, 20 May 2017 20:13:35 +0000
Message-ID: <25819.c302896025@nixpkgs.nixlore.dev>
In-Reply-To: <25819@nixpkgs.nixlore.dev>
References: <25819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25819#issuecomment-302896025
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably an SIP issue. Something to try is:

```
chflags nouchg /nix/store/diw4mj51kw8njrv36ah7b3bjmkmvamph-pinentry-mac-0.9.4/Applications/pinentry-mac.app/Contents/PkgInfo
```
