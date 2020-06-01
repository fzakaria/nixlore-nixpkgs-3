From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireless nixos module name leads to confusion
Date: Mon, 01 Jun 2020 21:39:27 +0000
Message-ID: <73942.c637126367@nixpkgs.nixlore.dev>
In-Reply-To: <73942@nixpkgs.nixlore.dev>
References: <73942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73942#issuecomment-637126367
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a good first start would be to rename this to `services.wpa_supplicant` (and not yet be backend independent). Any takers?
