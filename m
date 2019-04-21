From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardened: option to use hardened-malloc systemwide
Date: Sun, 21 Apr 2019 12:25:53 +0000
Message-ID: <59955.c485247581@nixpkgs.nixlore.dev>
In-Reply-To: <59955@nixpkgs.nixlore.dev>
References: <59955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59955#issuecomment-485247581
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat :grin:  - you might like to consider making this a setting that can generally cope with "alternative malloc implementations" rather than just a boolean - I'm looking at one or two more "hardened mallocs" which I'm considering adding.
