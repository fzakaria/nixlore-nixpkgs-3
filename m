From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation regression due to CC and CXX being set
Date: Sun, 25 Jan 2015 14:02:31 +0000
Message-ID: <5949.c71374311@nixpkgs.nixlore.dev>
In-Reply-To: <5949@nixpkgs.nixlore.dev>
References: <5949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5949#issuecomment-71374311
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric I'm not sure, pinging the people who have been doing the work in this area ( @joelteon @jwiegley @copumpkin @gridaphobe @edolstra )

@ambrop72 assuming these variables have to be set (and I don't know if they do), what should they be set to in the cross-compilation case? Note that staging has https://github.com/NixOS/nixpkgs/commit/7dc57a389e3d3eb5b5e8de3b02dfe469496fad1a , so we can refine this logic further if needed.
