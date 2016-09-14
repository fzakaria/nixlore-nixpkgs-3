From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos successfully activate broken systemd timer
Date: Wed, 14 Sep 2016 21:09:19 +0000
Message-ID: <18593.c247154436@nixpkgs.nixlore.dev>
In-Reply-To: <18593@nixpkgs.nixlore.dev>
References: <18593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18593#issuecomment-247154436
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now when I have any broken systemd service, nix throws error after activating the system and tells that service X didn't start properly (but activation is finished). 

This behaviour is not consistent because timer services are kind of excluded from this check. 
I'm not adding feature not changing main behaviour of nix, I just want this to be consistent across all systemd services.
