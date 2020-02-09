From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-gdkx11: restrict to versions below 4
Date: Sun, 09 Feb 2020 17:30:20 +0000
Message-ID: <79525.c583871269@nixpkgs.nixlore.dev>
In-Reply-To: <79525@nixpkgs.nixlore.dev>
References: <79525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79525#issuecomment-583871269
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested it like you do and yes, then it fails, but when I regenerate the hackage-packages.nix using hackage2nix and then build the package it succeeds. 

Don't know whats the difference in the generated derivations, but there is one. Maybe @peti knows more about it?
