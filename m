From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add epub for nixpkgs manual ( #15575 )
Date: Tue, 19 Jul 2016 23:15:22 +0000
Message-ID: <17053.c233794669@nixpkgs.nixlore.dev>
In-Reply-To: <17053@nixpkgs.nixlore.dev>
References: <17053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17053#issuecomment-233794669
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR so that Calibre now shows the title "Nixpkgs Contributors Guide" and author "NixOS community".

The Travis build seem to run into a timeout

```
*** Downloading ‘https://cache.nixos.org/nar/0n8pa5ksvg8q1r5r5jgkpda7l62v5nz05zkn8247c874q8213vam.nar.xz’ to ‘/nix/store/h4cwhrw4ryfjal0wycyp17disszn6xjx-stdenv-darwin’...
=== Reviewing PR 17053 : add epub for nixpkgs manual ( #15575 )
==> Creating nixpkgs repo in /Users/travis/.nox/nixpkgs
==> We're in a git repo, trying to fetch it
No output has been received in the last 10m0s, this potentially indicates a stalled build or something wrong with the build itself.
The build has been terminated
```
