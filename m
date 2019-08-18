From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sun, 18 Aug 2019 21:12:41 +0000
Message-ID: <57429.c522355834@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#issuecomment-522355834
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst: All the ETag test does is doing a switch-to-configuration to another config (btw. moving that to `nesting.clone` as well could be a good idea), so I guess if something fails during that, I think it's a bug of this PR, because that's essentially what's happening in `nixos-rebuild switch`. What's the error you're getting?
