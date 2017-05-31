From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fix electrum dependencies
Date: Wed, 31 May 2017 06:35:13 +0000
Message-ID: <26251.c305097705@nixpkgs.nixlore.dev>
In-Reply-To: <26251@nixpkgs.nixlore.dev>
References: <26251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26251#issuecomment-305097705
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I just noticed there were evaluation errors so I reverted it. Furthermore, the expressions are supposed to be in `pkgs/development/python-modules/<pname>/default.nix`. Unfortunately there's a lot that aren't.
