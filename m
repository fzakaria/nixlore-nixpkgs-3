From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 23 Oct 2017 16:33:05 +0000
Message-ID: <30399.c338718134@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-338718134
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: So after digging into the `builtins` suggestions, all three of `fetchTarball`, `builtins.fetchgit`, and `builtins.fetchurl` do not work in restricted mode, so they fail on Hydra if I remember correctly.  So I'm not sure that Nix 1.12 will solve these issues for us and we may still have to stick with `fetchFromGitHub`
