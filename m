From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Increase nix-instantiate heap size in eval-release.sh
Date: Mon, 26 Nov 2018 18:16:29 +0000
Message-ID: <50990.c441741934@nixpkgs.nixlore.dev>
In-Reply-To: <50990@nixpkgs.nixlore.dev>
References: <50990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50990#issuecomment-441741934
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I don't understand what is exactly the impact of variable, but if I don't set it to 2G, this script fails. Does it work for you without this change?
