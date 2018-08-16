From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Set absolute sonames
Date: Thu, 16 Aug 2018 09:39:44 +0000
Message-ID: <45105.c413486426@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105#issuecomment-413486426
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also only run on linux, I just realised. Not sure how exactly to do this though — it should probably be in `pkgs/stdenv/linux` somewhere rather than `pkgs/stdenv/generic/default.nix` and guarded by `isLinux`?
