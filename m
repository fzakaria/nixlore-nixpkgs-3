From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eve: 0.6.1 -> 0.7.4
Date: Thu, 14 Sep 2017 15:30:31 +0000
Message-ID: <29342.c329519359@nixpkgs.nixlore.dev>
In-Reply-To: <29342@nixpkgs.nixlore.dev>
References: <29342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29342#issuecomment-329519359
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reached out to eve project on IRC to see if there's a technical reason `setup.py` requires older versions. If there's not, I can patch `setup.py`. If there is, I agree, lets mark as broken and move on! Users can always use pypi2nix to use this module with the required python libraries if needed.
