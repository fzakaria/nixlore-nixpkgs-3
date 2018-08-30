From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: remove darwin-specific derivations
Date: Thu, 30 Aug 2018 13:47:50 +0000
Message-ID: <45635.c417325604@nixpkgs.nixlore.dev>
In-Reply-To: <45635@nixpkgs.nixlore.dev>
References: <45635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45635#issuecomment-417325604
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume the linux rebuild is just about not passing `virgl` twice anymore EDIT: and other nitpicks like different order of `buildInputs`, `mkdir -p $out/nix-support`.
