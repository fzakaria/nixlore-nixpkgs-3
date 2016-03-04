From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restrict nixpkgs
Date: Fri, 04 Mar 2016 15:03:47 +0000
Message-ID: <13625.c192313477@nixpkgs.nixlore.dev>
In-Reply-To: <13625@nixpkgs.nixlore.dev>
References: <13625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13625#issuecomment-192313477
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know, but just by your (@vcunat) description I see, that this approach does not follow the same declarative mechanisms, it is not used from 'inside' nix. E.g. `nix-env` does not 'see' this, I cannot search for packages from foreign repositories. It is not part of the system configuration that I save in /etc/nixos/\* files but magic environment variables. Currently this is a bunch of possibilities and open ends but not consistent tooling. And there is a lack of documentation.

Second, I imagine repositories being installable just like 'normal' packages. They really should be the same thing. They should be manageable, updatable and much more important, searchable.
