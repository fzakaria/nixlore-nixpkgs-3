From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Mon, 10 Jul 2023 12:59:54 +0000
Message-ID: <81460.c1628913052@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1628913052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're also going to run into ordering problems with mods. 

![image](https://github.com/NixOS/nixpkgs/assets/131599/e697a2a7-6027-42ac-8712-ff2b60a4b4e6)

https://www.knot-dns.cz/docs/latest/html/configuration.html#query-modules
