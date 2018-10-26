From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update R packages
Date: Fri, 26 Oct 2018 13:08:43 +0000
Message-ID: <49105.c433401490@nixpkgs.nixlore.dev>
In-Reply-To: <49105@nixpkgs.nixlore.dev>
References: <49105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49105#issuecomment-433401490
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something like 13,000 packages on CRAN so providing a full list of "important" upgrades is hard. Nix says that it provides all CRAN packages so I assumed there was a script somewhere ([here?](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/generate-r-packages.R)) to update them.

You can test all R packages by doing:
```
R CMD check <package-name>.tar.gz
```
