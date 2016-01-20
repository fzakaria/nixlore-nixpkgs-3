From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 20 Jan 2016 21:56:28 +0000
Message-ID: <7701.c173373894@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-173373894
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linking issues turned out to be really rare so I fixed them up individually instead (all that I've found so far, I think). We'll see after Hydra evaluates these latest changes, but I think we might really merge it all within a couple weeks. The only blocker stuff I know of: polishing handling of default outputs and perhaps some explanations/docs.
