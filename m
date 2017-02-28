From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: add pyhepmc, graphviz; bump rootpy
Date: Tue, 28 Feb 2017 16:44:50 +0000
Message-ID: <23094.c283094556@nixpkgs.nixlore.dev>
In-Reply-To: <23094@nixpkgs.nixlore.dev>
References: <23094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23094#issuecomment-283094556
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce exactly your result. I'm not sure what is going on, probably bitbucket gets triggered by some different http headers that fetchpatch could send. I will just put the patch itself to the repo. Hope that's alright.

**edit:** fetchpatch does postprocessing which nix-prefetch-url doesn't do - that's why hashes differ
