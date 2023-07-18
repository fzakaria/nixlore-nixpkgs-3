From: "dummy987654321" <dummy987654321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Tue, 18 Jul 2023 06:44:00 +0000
Message-ID: <81460.c1639597224@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1639597224
X-GitHub-Login: dummy987654321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think you should keep `extraConfig`. To achieve this you can make `settings` and `extraConfig` exclusive with an assertion.
