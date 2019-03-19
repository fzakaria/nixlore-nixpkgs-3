From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Tue, 19 Mar 2019 18:20:07 +0000
Message-ID: <19663.c474510621@nixpkgs.nixlore.dev>
In-Reply-To: <19663@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#issuecomment-474510621
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're not up to date if you're getting errors about setcap and wlc.

See this commit: https://github.com/NixOS/nixpkgs-channels/commit/45004c6f6330b1ff6f3d6c3a0ea8019f6c18a930 It's in nixos-unstable and I know the change was ported into the 19.03 channel as well.
