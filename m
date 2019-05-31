From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190406 -> 0.0.20190531 and Change peers without tearing down the interface, handle DNS failures better
Date: Fri, 31 May 2019 22:37:22 +0000
Message-ID: <62325.c497880801@nixpkgs.nixlore.dev>
In-Reply-To: <62325@nixpkgs.nixlore.dev>
References: <62325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62325#issuecomment-497880801
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably either want to revert ced7cfc02523e1bbc636373d24b7d16110ee587e in 19.03, or backport this PR to 19.03. I guess doing the former makes more sense.
