From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages: IRKernel
Date: Sun, 30 Apr 2017 16:06:23 +0000
Message-ID: <25211.c298240869@nixpkgs.nixlore.dev>
In-Reply-To: <25211@nixpkgs.nixlore.dev>
References: <25211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25211#issuecomment-298240869
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IRKernel is distributed in a way that differs from other CRAN repositories. I don't know the details myself, I just know that the `generate-r-packages.R` tool we use to generate all other package sets (and which generated the IRKernel set in the past) no longer works. If someone else figures out how to remedy that issue, we'll be more than happy to merge such a PR. Personally, I am not going to work on that subject, though.
