From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Tue, 25 Sep 2018 18:55:24 +0000
Message-ID: <34444.c424460421@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-424460421
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Could you help updating this platforms line in `boost`: https://github.com/NixOS/nixpkgs/blob/18.03/pkgs/development/libraries/boost/generic.nix#L92? Currently Hydra attempts to build `boost155` for Aarch64 and fails.
