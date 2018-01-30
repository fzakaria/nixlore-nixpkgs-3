From: "oleks" <oleks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: Unable to open (Drawing|Annotating)Tools XML when being run via nix-shell
Date: Tue, 30 Jan 2018 10:15:37 +0000
Message-ID: <30977.c361546241@nixpkgs.nixlore.dev>
In-Reply-To: <30977@nixpkgs.nixlore.dev>
References: <30977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30977#issuecomment-361546241
X-GitHub-Login: oleks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue, and unless I also list the package `breeze-icons` in [my `configuration.nix`](https://github.com/oleks/chaika-nixos/blob/master/configuration.nix), I get all of the below errors:
```
Unable to open DrawingTools XML definition
Unable to open AnnotatingTools XML definition
Icon theme "breeze" not found.
Icon theme "breeze" not found.
Error: standard icon theme "breeze" not found!
Icon theme "breeze" not found.
Icon theme "breeze" not found.
Error: standard icon theme "breeze" not found!
```
