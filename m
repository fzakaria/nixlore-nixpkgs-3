From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Wed, 01 Apr 2020 23:50:40 +0000
Message-ID: <83909.c607544863@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-607544863
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This fully parses the Nix files and does replacement based on the AST node, not on strings. As such I'm very confident that it should work very well without false negative or positives, and I'd be in favor of using it instead. 

Hmmm. Last PR with nixpkgs-fmt over Nixpkgs showed that hnix has some differences with Nix about exact possibilities in unquoted URLs…
