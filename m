From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Sat, 11 Jul 2020 19:29:52 +0000
Message-ID: <73795.c657116787@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-657116787
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I would not do that in this pull request, it is already a big enough change and removing unversioned config dir would make it harder to determine what caused potential issue.

Okay. I assume such a change only is in the module system, so we could file the followup PR to master once this has cycled through staging.
