From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config is unable to find packages even though installed
Date: Mon, 11 Jun 2018 10:09:08 +0000
Message-ID: <41825.c396192331@nixpkgs.nixlore.dev>
In-Reply-To: <41825@nixpkgs.nixlore.dev>
References: <41825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41825#issuecomment-396192331
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't install libraries through nix-env or systemPackages. See https://nixos.wiki/wiki/FAQ/Libraries for details.
