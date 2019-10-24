From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotierone doesn't leave networks if they are removed from nix config
Date: Thu, 24 Oct 2019 23:59:50 +0000
Message-ID: <61079.c546146902@nixpkgs.nixlore.dev>
In-Reply-To: <61079@nixpkgs.nixlore.dev>
References: <61079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61079#issuecomment-546146902
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed that is what it does. I added this option so that if you bootstrap a box that's going to only be accessible via Zerotier, you can make sure it joins your network rather than be unreachable.

I suppose we should make the impure nature of this option clearer in the description?
