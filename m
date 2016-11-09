From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Wed, 09 Nov 2016 17:24:41 +0000
Message-ID: <18660.c259472227@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-259472227
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I took a look and think you're talking about the code at the bottom of `pkgs/build-support/agda/default.nix`. I can't yet understand what's going on or what the purpose of the `extension` arg is (which seems to be the raison d'être for the `self`/`super` distinction). I can't find docs in-tree, in the manual, in commit messages or PR comments, and I see only `extension = self: super: {}` being passed for that arg. Can you please provide some more explanation and/or concrete examples?
