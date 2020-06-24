From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Docker-related cross-compilation fixes
Date: Wed, 24 Jun 2020 08:34:31 +0000
Message-ID: <68900.c648680075@nixpkgs.nixlore.dev>
In-Reply-To: <68900@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900#issuecomment-648680075
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nspin I'm just preparing a PR and building for armv7l here to see if it works fine.

on the `remove references-to`-issue: @Mic92 suggested adding `find $out/libexec -type f -exec ${removeExpr removeReferences} '{}' + || true` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-packages/generic/default.nix#L214)
