From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Mon, 30 Aug 2021 08:36:31 +0000
Message-ID: <55635.c908155423@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#issuecomment-908155423
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still would like to leverage the nixpkgs module system to merge configurations but I am unlikely to do it soon. It's now easier to generate your own config via utilities in pkgs/applications/editors/neovim/utils.nix too. Thus closing for now.
