From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config request: put in useDHCP stuff in hardware-configuration.nix
Date: Wed, 01 Apr 2020 12:59:35 +0000
Message-ID: <73595.c607234215@nixpkgs.nixlore.dev>
In-Reply-To: <73595@nixpkgs.nixlore.dev>
References: <73595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73595#issuecomment-607234215
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think this issue is a result of deprecating networking.useDHCP, which I object to: #75515.

yes, that is my point. this specific problem should be fixed in that issue

i  understand this issue as there shouldn't be system specific confic in `configuration.nix` but i think they do belong there.

defaults should be in nixos module and not in `hardware-configuration.nix`
