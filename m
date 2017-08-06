From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome 3 doesn't remember favorites
Date: Sun, 06 Aug 2017 19:39:28 +0000
Message-ID: <25906.c320527696@nixpkgs.nixlore.dev>
In-Reply-To: <25906@nixpkgs.nixlore.dev>
References: <25906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25906#issuecomment-320527696
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixxie: Running the "gnome3" NixOS test:

```
$ cd my-nixpkgs-working-tree-cloned-from-github
nix-build nixos/tests/gnome3.nix
```

Then open ./result/log.html in your browser to view the result.
