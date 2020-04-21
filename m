From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Tue, 21 Apr 2020 03:49:00 +0000
Message-ID: <75827.c616934912@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-616934912
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're currently having some issues with `scipy` not building on master; see https://github.com/NixOS/nixpkgs/pull/85636 for details.  This is going to make it much easier to overlay `mkl` across the scientific computing stack, though, so we can simplify some of the `pytorch` options once it stabilizes!  

Once we get everything building again in master I will take a closer look at this PR; hopefully in a day or two.
