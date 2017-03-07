From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwix: refactor and fix expression
Date: Tue, 07 Mar 2017 11:02:38 +0000
Message-ID: <23525.c284690661@nixpkgs.nixlore.dev>
In-Reply-To: <23525@nixpkgs.nixlore.dev>
References: <23525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23525#issuecomment-284690661
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Graham Christensen <notifications@github.com> writes:

> kiwix appears to still be broken after this PR?
>
>     error: cannot coerce a set to a string, at /home/grahamc/projects/nixpkgs/pkgs/applications/misc/kiwix/default.nix:64:3
>

Are you sure?

~~~~
$ git checkout pkg/pretty-kiwix ; nix-build ./default.nix -A kiwix
Already on 'pkg/pretty-kiwix'
Your branch is ahead of 'upstream/master' by 2 commits.
  (use "git push" to publish your local commits)
/nix/store/nfpmd21qawljr4m9bykml3ays5b6pb5s-kiwix-0.9
~~~~

Works for me.
