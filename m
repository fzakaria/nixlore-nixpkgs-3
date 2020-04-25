From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: add trust paths
Date: Sat, 25 Apr 2020 17:51:49 +0000
Message-ID: <86011.c619416860@nixpkgs.nixlore.dev>
In-Reply-To: <86011@nixpkgs.nixlore.dev>
References: <86011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86011#issuecomment-619416860
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would worry about what this causes outside of NixOS. But perhaps `/etc` is read-only everywhere so if the path does not exist, it would be the same as before.

I see that the flag is `trust-paths`, so perhaps it recurses them. 
So we could add a path to support non-nixos.
