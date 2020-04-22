From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: onionshare
Date: Wed, 22 Apr 2020 11:20:44 +0000
Message-ID: <83029.c617716424@nixpkgs.nixlore.dev>
In-Reply-To: <83029@nixpkgs.nixlore.dev>
References: <83029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83029#issuecomment-617716424
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running it as
```
nix run nixpkgs.nur.repos.lourkeur.onionshare --command onionshare-gui
```
on stable-19.09 also works as advertised (tested: Download with Tor Browser on Ubuntu)

@lourkeur The `.nix` also LGTM, so feel free to open the PR against `nixpkgs`.
