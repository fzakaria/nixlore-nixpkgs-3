From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 16:38:24 +0000
Message-ID: <19470.c253267213@nixpkgs.nixlore.dev>
In-Reply-To: <19470@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#issuecomment-253267213
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, not sure what you mean about starting from scratch. If you use this PR, it should cause an über-rebuild because I changed the bootstrap tools, which causes literally everything else to change hash. I'd be very surprised if you were able to reuse any derivations except for fixed-output ones.
