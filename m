From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylightning: init at 0.0.7.3
Date: Mon, 09 Sep 2019 11:37:16 +0000
Message-ID: <68311.r285445372@nixpkgs.nixlore.dev>
In-Reply-To: <68311@nixpkgs.nixlore.dev>
References: <68311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68311#pullrequestreview-285445372
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

0cb04c9b4f93622ebf98b564e5dc1dbd07576d05 works for me. Fwiw, we've been using a very similar package in nix-bitcoin for a while now (https://github.com/fort-nix/nix-bitcoin/blob/master/pkgs/pylightning/default.nix) and having it in the nixpkgs would be preferred.

Reviewed-by: jonasnick <jonasnick@users.noreply.github.com>
