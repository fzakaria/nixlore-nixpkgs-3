From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Tue, 27 Nov 2012 22:29:31 +0000
Message-ID: <185.c10780513@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10780513
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a better attempt to figure out what was broken in python-rework compared to nixpkgs trunk: 

https://gist.github.com/4157564

Unless I made a mistake there, once we have python27Packages.pycurl and salut_a_toi fixed, I'm happy to merge.
