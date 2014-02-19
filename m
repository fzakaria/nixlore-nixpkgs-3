From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.2.nix link on Darwin
Date: Wed, 19 Feb 2014 19:31:01 +0000
Message-ID: <1779.c35538065@nixpkgs.nixlore.dev>
In-Reply-To: <1779@nixpkgs.nixlore.dev>
References: <1779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1779#issuecomment-35538065
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we probably wouldn't know about breakage, as I can't see it built by Hydra on darwin. It seems we are missing darwin in platforms attribute of some depending apps, right?
