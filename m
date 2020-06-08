From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc-crossref can't be built, since it requires pandoc < 2.5, and nixpkgs pandoc is 2.5
Date: Mon, 08 Jun 2020 07:15:48 +0000
Message-ID: <53998.c640414754@nixpkgs.nixlore.dev>
In-Reply-To: <53998@nixpkgs.nixlore.dev>
References: <53998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53998#issuecomment-640414754
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing as `pandoc-crossref` builds and runs now according to:

```
nix run nixpkgs.haskellPackages.pandoc-crossref -c pandoc-crossref --help
```
