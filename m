From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Thu, 13 Feb 2020 17:59:31 +0000
Message-ID: <79532.c585890595@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-585890595
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the branchoff already happened, this won't happen for 20.03 anymore, still: can we add it to the 20.09 changelog?

The multiple default routes are a good point - I assume it's fine to merge a version downing the interfaces, give it some time in master, and see if this causes any other problems (if we add a comment in the release notes why this was done)
