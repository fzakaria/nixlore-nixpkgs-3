From: "dawidsowa" <dawidsowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkpad-scripts: init at 4.12.0
Date: Thu, 27 Feb 2020 22:57:44 +0000
Message-ID: <81007.c592220465@nixpkgs.nixlore.dev>
In-Reply-To: <81007@nixpkgs.nixlore.dev>
References: <81007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81007#issuecomment-592220465
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel stupid, but I've just realized that `nix-build` haven't actually used Makefile.
So, documentation isn't build.
