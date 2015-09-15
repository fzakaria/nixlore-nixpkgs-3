From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages multiprocessing: remove package
Date: Tue, 15 Sep 2015 11:59:04 +0000
Message-ID: <9873.c140367458@nixpkgs.nixlore.dev>
In-Reply-To: <9873@nixpkgs.nixlore.dev>
References: <9873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9873#issuecomment-140367458
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Nice one !
As the project has already been fixed upstream, do you mind updating you PR to remove the patchPhase and update the git commit ?

You might also find my INGInious service definition useful: [branch inginious-service](/layus/nixpkgs/tree/inginious-service) in  [file nixos/modules/services/web-servers/lighttpd/inginious.nix](/layus/nixpkgs/tree/inginious-service/nixos/modules/services/web-servers/lighttpd/inginious.nix)

At the moment, it works for local and remote installs but it lacks the automatic pull of docker containers.
Any help welcome !
