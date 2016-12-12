From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Mon, 12 Dec 2016 14:21:43 +0000
Message-ID: <20844.c266442549@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-266442549
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm propagating `updateScript` results in double update when `nix-shell update.nix --argstr maintainer garbas` is executed, i.e., both `firefox-bin` and `firefox-bin-unwrapped` will be updated.
