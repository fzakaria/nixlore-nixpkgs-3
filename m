From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] set min version back to 1.11
Date: Tue, 18 Sep 2018 01:24:07 +0000
Message-ID: <46401.c422222520@nixpkgs.nixlore.dev>
In-Reply-To: <46401@nixpkgs.nixlore.dev>
References: <46401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46401#issuecomment-422222520
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just trying to upgrade from a really old installer image (nixos-unstable circa 17.03 or 17.09) and I hit an issue where the nixos-18.03 channel did not evaluate *without* Nix 2.0. So even going to 18.03 required a Nix upgrade. [When I am less tired I'll try to reproduce this and make a proper issue.]
