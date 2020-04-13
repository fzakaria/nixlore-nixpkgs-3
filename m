From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish shell (3.0.2) unable to find $pager for built-ins
Date: Mon, 13 Apr 2020 17:28:22 +0000
Message-ID: <85158.c613001557@nixpkgs.nixlore.dev>
In-Reply-To: <85158@nixpkgs.nixlore.dev>
References: <85158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85158#issuecomment-613001557
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this as well: It's the default value of $PAGER, defined in `nixos/modules/programs/environment.nix`.
