From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 17:54:00 +0000
Message-ID: <47426.c425185187@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425185187
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my darwin box:
```
# nix-build . -A texlive.combined.scheme-basic
/nix/store/2wcfzkv9a28rqahn6mdjiy1dnzhk65ak-texlive-combined-basic-2018
```
So ```2wcf...``` matches, that means grahamcofborg is building the latest commit now.
