From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make the nixpkgs symlink permanent
Date: Tue, 27 Nov 2018 14:48:50 +0000
Message-ID: <51026.c442084768@nixpkgs.nixlore.dev>
In-Reply-To: <51026@nixpkgs.nixlore.dev>
References: <51026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51026#issuecomment-442084768
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra one use-case is if I want to try nixpkgs-unstable on nixos. I also think that it's convenient to be able to just set `NIX_PATH=$PWD nix run nixpkgs.hello` for example.
