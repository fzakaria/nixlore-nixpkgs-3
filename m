From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable networking.firewall by default
Date: Sat, 20 Feb 2016 16:44:28 +0000
Message-ID: <12957.c186649143@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-186649143
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to suggest to make the nixos installer put `networking.firewall.enable = $WHATEVER` into the initial configuration.nix file, because then I don't think the default value matters as much; the user will become aware of this important setting and set it to his/her liking.

But then I realized that this **is what this PR does**.

So +1 from me. (I don't care that much about the default setting, but it clearly needs to be more visible, and this PR does that.)
