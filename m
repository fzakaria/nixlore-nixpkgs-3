From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't use `encoding-io` in `ghcWithPackages`
Date: Wed, 20 Feb 2019 11:50:05 +0000
Message-ID: <55854.c465542900@nixpkgs.nixlore.dev>
In-Reply-To: <55854@nixpkgs.nixlore.dev>
References: <55854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55854#issuecomment-465542900
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well its quite a large package set, so its quite hard to guarantee that _every_ package will build.
@peti can you give a more satisfactory answer?
Also there is a list of [workarounds](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix), if it matters to you, you can add it there I guess.
