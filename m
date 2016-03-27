From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sun, 27 Mar 2016 17:04:15 +0000
Message-ID: <10851.c202104501@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202104501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wonder if the security workflow could be tweaked so that `self.chicken` vs. `chicken` doesn't matter. It's a bit non-intuitive, as I think the set should feel as "recursive attrset that can have parts overrided". And IMO for normal evaluation it _is_ the same as we have a fixed point (tested with `chicken` at least).
