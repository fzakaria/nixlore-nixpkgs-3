From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doas: let wheel keepEnv by default
Date: Thu, 21 May 2020 21:14:45 +0000
Message-ID: <88546.c632349837@nixpkgs.nixlore.dev>
In-Reply-To: <88546@nixpkgs.nixlore.dev>
References: <88546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88546#issuecomment-632349837
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this cause `doas` to propagate the env by default, or just allow for it? Does that follow `sudo`'s behavior in nixos?
