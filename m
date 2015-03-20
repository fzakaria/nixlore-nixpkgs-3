From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add packages for a number of fonts.
Date: Fri, 20 Mar 2015 07:35:45 +0000
Message-ID: <6793.c83943463@nixpkgs.nixlore.dev>
In-Reply-To: <6793@nixpkgs.nixlore.dev>
References: <6793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6793#issuecomment-83943463
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea: what about naming each fontconfig file by the font-family name that it overrides. Those file collisions would then be resolved by standard priorities that users can set. (We would need to add some files of those names to the original fonts as well, e.g. valid empty font configs.)
