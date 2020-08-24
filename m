From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config.nix: Add extraModules parameter for opt-in purity
Date: Mon, 24 Aug 2020 02:29:15 +0000
Message-ID: <51850.r473084716@nixpkgs.nixlore.dev>
In-Reply-To: <51850@nixpkgs.nixlore.dev>
References: <51850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51850#pullrequestreview-473084716
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes a lot of sense to do this. `extraModules` isn't much different than `baseModules` or `modules` internally

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
