From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-gaps: init at 4.12
Date: Fri, 10 Jun 2016 12:58:05 +0000
Message-ID: <15917.c225175020@nixpkgs.nixlore.dev>
In-Reply-To: <15917@nixpkgs.nixlore.dev>
References: <15917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15917#issuecomment-225175020
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fmthoma 
- two files for i3 package (like you implemented with overrideDerivation)
- move `pkgs/applications/window-managers/i3-gaps/default.nix` to `pkgs/applications/window-managers/i3/gaps.nix` to have all i3 stuff in one folder
- one i3 nixos module that would work with both i3 packages

sorry i'm a bit short on time today to explain all in details, so i tried to put everything in short bullet points. please ask if something does not makes sense. thank you for your hard work and patience.
