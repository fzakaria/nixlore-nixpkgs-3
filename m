From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pillow: Fix build on non-NixOS systems
Date: Mon, 05 Mar 2018 10:57:06 +0000
Message-ID: <36323.c370383402@nixpkgs.nixlore.dev>
In-Reply-To: <36323@nixpkgs.nixlore.dev>
References: <36323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36323#issuecomment-370383402
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, that was fast! Thanks

The build now succeeds.

It seems like this problem should have been prevented by sandboxing. I thought I have sandboxing enabled (`sandbox = true` in `~/nix.conf`) but is there a way to confirm nix is actually using sandboxing?
