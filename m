From: "tkvogt" <tkvogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit fails behind proxy
Date: Sat, 04 Nov 2023 18:26:41 +0000
Message-ID: <66614.c1793514483@nixpkgs.nixlore.dev>
In-Reply-To: <66614@nixpkgs.nixlore.dev>
References: <66614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66614#issuecomment-1793514483
X-GitHub-Login: tkvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it by going to /nix/store and search for ghcjs-base ....drv
Then I changed
```git://github.com/ghcjs/ghcjs-base```
to
```https://github.com/ghcjs/ghcjs-base```
