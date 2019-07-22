From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Mon, 22 Jul 2019 17:51:27 +0000
Message-ID: <51947.c513886611@nixpkgs.nixlore.dev>
In-Reply-To: <51947@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#issuecomment-513886611
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS module commits should start with "nixos/thelounge: ", and I'd put both last commits into a single one named "nixos/thelounge: init" (no version because the module is version-agnostic, and no separate commit for the non-dynamic thing because that was just addressing feedback from a review)
