From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: move perl-bindings inside common function
Date: Sun, 03 Feb 2019 21:40:24 +0000
Message-ID: <47316.c460091275@nixpkgs.nixlore.dev>
In-Reply-To: <47316@nixpkgs.nixlore.dev>
References: <47316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47316#issuecomment-460091275
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break the perl bindings in Nix 1 which I noticed while testing the Hydra bump in #55101 with Nix1.

I'll probably push a fix onto the `hydra-update` branch for this before updating.
