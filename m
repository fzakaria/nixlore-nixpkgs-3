From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: allow dependencies for python scripts
Date: Thu, 07 Mar 2019 04:12:31 +0000
Message-ID: <55933.c470377808@nixpkgs.nixlore.dev>
In-Reply-To: <55933@nixpkgs.nixlore.dev>
References: <55933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55933#issuecomment-470377808
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During a routine bump of texlive I found out how to override `texlive.pygmentex`. This is already done for `biber`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/bin.nix#L287

If you want to tie `pygmentex`'es version to `texlive` you can do it in a way similar to https://github.com/NixOS/nixpkgs/pull/56797/commits/4e103fb65174bcd42f8455556d99da12a1019b86
