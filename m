From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request for packaging: spellcheck
Date: Sat, 16 Jul 2016 11:00:57 +0000
Message-ID: <17006.c233125202@nixpkgs.nixlore.dev>
In-Reply-To: <17006@nixpkgs.nixlore.dev>
References: <17006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17006#issuecomment-233125202
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been packaged for a long time, really, both in `master` and in `release-16.03`:
```
nix-env -f "<nixpkgs>" -iA haskellPackages.ShellCheck
```
