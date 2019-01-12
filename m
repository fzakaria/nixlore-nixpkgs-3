From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Sat, 12 Jan 2019 23:12:34 +0000
Message-ID: <53843.c453788252@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-453788252
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, perhaps, but I'd imagine they're both used quite heavily. Also recreating the the `desktopManager.default+windowManager.default` manually also seems like chore, though I'm not certain how common it us to mix those in reality.
