From: "goodwillcoding" <goodwillcoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stripPrefix logic in nixpkgs/nixos/doc/manual/default.nix doesn't properly handle symlinks in NIX_PATH
Date: Sat, 14 Jun 2014 20:33:13 +0000
Message-ID: <1459.c46098859@nixpkgs.nixlore.dev>
In-Reply-To: <1459@nixpkgs.nixlore.dev>
References: <1459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1459#issuecomment-46098859
X-GitHub-Login: goodwillcoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra  @iElectric @mstone @shlevy 
 I can confirm that this is no longer a problem. 

Was fixed here: https://github.com/NixOS/nixpkgs/commit/a7d31fe4491fe18ddc1f80711bc32fb05a19486b

IMHO we can close the issues
