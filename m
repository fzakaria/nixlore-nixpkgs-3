From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sat, 05 Jan 2019 11:25:35 +0000
Message-ID: <48337.c451647387@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-451647387
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan: Hm, you're right, I've missed that. So it's probably fine and we can still change that once we find nonconforming clients out there.
