From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix buildEnv passthru when using .override
Date: Sat, 18 Jan 2020 15:36:13 +0000
Message-ID: <77978.c575909324@nixpkgs.nixlore.dev>
In-Reply-To: <77978@nixpkgs.nixlore.dev>
References: <77978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77978#issuecomment-575909324
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this doesn't work because packages rely on `self.override` being available :(
