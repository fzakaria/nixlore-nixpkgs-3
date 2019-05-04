From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Sat, 04 May 2019 23:13:11 +0000
Message-ID: <59111.c489372522@nixpkgs.nixlore.dev>
In-Reply-To: <59111@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#issuecomment-489372522
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes two commits is fine. One for adding yourself to the maintainers list, and the other one for the package init is what would be expected. And thanks for the contribution!

* * *

The [Making patches](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) section of the manual has the exact format for packages and modules.

The manual explains it as “Make commits of logical units”. The main idea being that yes, while developing things are messy, and it's natural, they're not necessarily what's published here. It is “a smell”, but I'm not sure it's a bad smell, considering the scope of Nixpkgs, and how git, this way, becomes the history of the main changes, not the development history of separate features. This is part of [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
