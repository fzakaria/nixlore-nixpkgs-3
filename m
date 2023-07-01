From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotierone doesn't leave networks if they are removed from nix config
Date: Sat, 01 Jul 2023 18:11:43 +0000
Message-ID: <61079.c1616029966@nixpkgs.nixlore.dev>
In-Reply-To: <61079@nixpkgs.nixlore.dev>
References: <61079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61079#issuecomment-1616029966
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i stumbled upon this today and was surprised as well.

how about we add a boolean option like `clearOtherNetworksOnStartup` that does what it says?
