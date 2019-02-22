From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix thumbnails generation in nautilus
Date: Fri, 22 Feb 2019 16:27:38 +0000
Message-ID: <56188.c466456895@nixpkgs.nixlore.dev>
In-Reply-To: <56188@nixpkgs.nixlore.dev>
References: <56188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56188#issuecomment-466456895
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if that's the (main) purpose of this sandbox.  I just thought you also need the thumbnailers to reside in the sandbox, and you won't have them there (in `/run/current-system`) unless you "install" them (i.e. presence in `/nix/store` isn't enough).
