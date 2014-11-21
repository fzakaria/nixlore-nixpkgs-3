From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nvidia drivers update
Date: Fri, 21 Nov 2014 21:54:20 +0000
Message-ID: <5070.c64044028@nixpkgs.nixlore.dev>
In-Reply-To: <5070@nixpkgs.nixlore.dev>
References: <5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5070#issuecomment-64044028
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the release branches it might (intuitively) be better to default to long-lived one. On unstable/master I would take the more bleeding-edge of these two, although I'm unsure if it's always the short-lived or the newest.

I fail to find any kind of policy about what is the difference between the two branches, but I expect both to be production-quality; note that they also ship beta (currently 346.16).

I still don't see users really need the choice. I don't remember anyone complaining the need to switch to another branch, and I don't much like maintaining two almost-identical files (unless it's useful for something).
