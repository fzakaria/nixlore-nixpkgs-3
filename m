From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python impure pip install: cannot import pycurl
Date: Sat, 05 Feb 2022 17:14:39 +0000
Message-ID: <80490.c1030662476@nixpkgs.nixlore.dev>
In-Reply-To: <80490@nixpkgs.nixlore.dev>
References: <80490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80490#issuecomment-1030662476
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, most likely it would be enough to add openssl and pkg-config to your environment (e.g. `nix-shell -p openssl pkg-config`).
