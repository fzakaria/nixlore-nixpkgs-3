From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: make module defaults comply with XEP-0423
Date: Fri, 01 May 2020 17:19:05 +0000
Message-ID: <86067.c622478477@nixpkgs.nixlore.dev>
In-Reply-To: <86067@nixpkgs.nixlore.dev>
References: <86067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86067#issuecomment-622478477
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per suggested by @flokli, I added a Prosody section to the NixOS manual in df52c29 explaining how to perform a basic setup.

You can use `nix-build nixos/release.nix -A manual.x86_64-linux && firefox result/share/doc/nixos/index.html` to generate the doc.
