From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspellWithDicts fails when running aspell
Date: Wed, 16 Aug 2017 16:07:51 +0000
Message-ID: <28318.c322820915@nixpkgs.nixlore.dev>
In-Reply-To: <28318@nixpkgs.nixlore.dev>
References: <28318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28318#issuecomment-322820915
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running
```
$(nix-build -E 'with import <nixpkgs> {}; aspellWithDicts(ps: with ps; [ en ])' )/bin/aspell -c file.tex
```
causes the same error. Running `aspell` without -c prints the help options.
