From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Wed, 09 Jul 2014 04:49:15 +0000
Message-ID: <3053.c48429789@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-48429789
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As another Darwin user, I see the same thing:
```
$ nix-shell -I nixpkgs=$HOME/src/nixpkgs '<nixpkgs>' -A taskwarrior
bash: [: -v: unary operator expected
```
