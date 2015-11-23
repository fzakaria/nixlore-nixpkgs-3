From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Mon, 23 Nov 2015 14:05:22 +0000
Message-ID: <10952.c158940299@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-158940299
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best thing to do would be to contribute a Nix package expression upstream with instructions for installing from it "out of tree". I'm not sure how to do that on Nix, but on Guix, it's just an environment variable:

```
$ GUIX_PACKAGE_PATH=~/my/private/pkgs guix install syncthing
```

That would make it super easy for Nix users to run whichever version they need.
