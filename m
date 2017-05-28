From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser can not be download
Date: Sun, 28 May 2017 15:09:28 +0000
Message-ID: <26184.c304520876@nixpkgs.nixlore.dev>
In-Reply-To: <26184@nixpkgs.nixlore.dev>
References: <26184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26184#issuecomment-304520876
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can `nix-prefetch-url that-link-which-works`.   The result should get picked up automatically afterwards, if the hash matches.
