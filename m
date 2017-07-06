From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elvish: 0.5 -> 0.9
Date: Thu, 06 Jul 2017 09:58:54 +0000
Message-ID: <27158.c313352525@nixpkgs.nixlore.dev>
In-Reply-To: <27158@nixpkgs.nixlore.dev>
References: <27158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27158#issuecomment-313352525
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why new version have a lot more depndencies listed in https://github.com/elves/elvish/blob/f84e406bb8740ac06b5bfd9839a809e5f6a8d713/Gopkg.lock than we have it in https://github.com/tjikini/nixpkgs/blob/eca3e8cc4be16b092e55295d69f58cf92297812f/pkgs/shells/elvish/deps.nix

I'm preparing go2nix v2 that will convert `Gopkg.lock` to `deps.nix` and I can do it for `elvish` later if this version works.

@tjikini did you test it somehow?
