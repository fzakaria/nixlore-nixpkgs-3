From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: respect meta.version in fetchurl output hash
Date: Thu, 16 Aug 2018 15:07:13 +0000
Message-ID: <43510.c413578636@nixpkgs.nixlore.dev>
In-Reply-To: <43510@nixpkgs.nixlore.dev>
References: <43510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43510#issuecomment-413578636
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchurl` is definitely still a fixed-output derivation. The third example triggers a rebuild because the `name` attribute (and therefore the store path) has changed.
