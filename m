From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update 0ad 0.0.16 -> 0.0.17
Date: Mon, 02 Feb 2015 11:50:53 +0000
Message-ID: <6097.c72444522@nixpkgs.nixlore.dev>
In-Reply-To: <6097@nixpkgs.nixlore.dev>
References: <6097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6097#issuecomment-72444522
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, nix-build fails while building 0AD whereas nix-shell does not. Do you use nix.useChroot = true; ?
