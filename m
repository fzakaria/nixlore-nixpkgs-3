From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 12.4.3 -> 12.5.0
Date: Thu, 28 Nov 2019 15:16:18 +0000
Message-ID: <74278.c559530475@nixpkgs.nixlore.dev>
In-Reply-To: <74278@nixpkgs.nixlore.dev>
References: <74278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74278#issuecomment-559530475
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz `yarn2nix-moretea.yarn2nix` should still work on master, but you're right - we should just call it `yarn2nix` if possible. Reverted in b5cbd819545.
