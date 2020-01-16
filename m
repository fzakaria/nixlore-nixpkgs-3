From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: fix tests
Date: Thu, 16 Jan 2020 00:59:15 +0000
Message-ID: <77796.c574929495@nixpkgs.nixlore.dev>
In-Reply-To: <77796@nixpkgs.nixlore.dev>
References: <77796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77796#issuecomment-574929495
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` but I can't tell if the output is a "pass":

I don't think there are packages that depend on quodlibet, so this shouldn't be an issue.

> I tried running `nix path-info -S nixpkgs.quodlibet` but it seems to be using the system `nixpkgs` as it says that the package is broken. How do I run it on the git repository?

I think you're missing `-I <path/to/nixpkgs>`. Let me try this out.
