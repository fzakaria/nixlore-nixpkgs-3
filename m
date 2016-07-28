From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Thu, 28 Jul 2016 21:15:57 +0000
Message-ID: <10950.c236027714@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-236027714
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably a similar issue. Here are a few questions to get things started:
- What version of nixos are you using?
- What graphics card are you using?
- What drivers are you using?
- Do you have 
  `nixpkgs.config.steam = pkgs.steam.override {
            newStdcpp = true;
    };` set somewhere in your nix-config?
