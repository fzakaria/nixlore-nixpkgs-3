From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad: Allow alternative path
Date: Tue, 08 Nov 2016 18:28:18 +0000
Message-ID: <20260.c259218471@nixpkgs.nixlore.dev>
In-Reply-To: <20260@nixpkgs.nixlore.dev>
References: <20260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20260#issuecomment-259218471
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I did think about that. However, I don't see why they would want it. The reason I would put this into Nixpkgs is that we could use this option in the xmonad module from what I can tell. That way, `xmonad.configPath` could simply point to wherever we want.

I will send this upstream, just to see what they say.
