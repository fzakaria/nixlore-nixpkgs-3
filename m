From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: Unable to open (Drawing|Annotating)Tools XML when being run via nix-shell
Date: Wed, 01 Nov 2017 01:48:39 +0000
Message-ID: <30977.c340955321@nixpkgs.nixlore.dev>
In-Reply-To: <30977@nixpkgs.nixlore.dev>
References: <30977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30977#issuecomment-340955321
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt applications are not expected to work from `nix-shell`, they should be installed into an environment.
