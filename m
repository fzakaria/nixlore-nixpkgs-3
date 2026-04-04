From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Sat, 04 Apr 2026 22:04:01 +0000
Message-ID: <81418.c4187819448@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-4187819448
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wrote a Home-Manager Module for declaratively configuring and setting up Burpsuite: [Red-Flake/burpsuite-nix](https://github.com/Red-Flake/burpsuite-nix?rgh-link-date=2026-04-04T21%3A47%3A39.000Z) You can install Extensions, configure settings, extension settings and set the cacertificate declaratively! Also added some other nice features like setting wordlists and cli flags

It would also be good to upstream to home-manager as it will expand more users to be able to declare burpsuite without relying a flake input.
