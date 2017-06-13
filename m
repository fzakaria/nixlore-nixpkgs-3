From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What exactly does environment.profiles do?
Date: Tue, 13 Jun 2017 05:16:04 +0000
Message-ID: <26542.c308009054@nixpkgs.nixlore.dev>
In-Reply-To: <26542@nixpkgs.nixlore.dev>
References: <26542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26542#issuecomment-308009054
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's about shell environment variables, apparently.  https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/shells-environment.nix#L17  The documentation of `environment.profileRelativeEnvVars` does explain that a little.
