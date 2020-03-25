From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add option to enable ozone (for Wayland)
Date: Wed, 25 Mar 2020 03:13:19 +0000
Message-ID: <82919.c603616136@nixpkgs.nixlore.dev>
In-Reply-To: <82919@nixpkgs.nixlore.dev>
References: <82919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82919#issuecomment-603616136
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add libglvnd to the wrapper to get it to start, but that was a long time ago, maybe things around GL init have changed? Otherwise it looks more complete than my attempt (which relies on @volth's chromium-git and even then I haven't properly rebased it since volth pushed their branch most recently). https://github.com/colemickens/nixpkgs-chromium/blob/master/pkgs/chromium-git/default.nix#L216
