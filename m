From: "dummy987654321" <dummy987654321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Mon, 10 Jul 2023 07:31:41 +0000
Message-ID: <81460.c1628396790@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1628396790
X-GitHub-Login: dummy987654321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should keep `extraConfig` with a deprecation warning for two reason:
1. This will help users making the transition
2. There may be some setups that are not doable with this pr that we didn't expected
