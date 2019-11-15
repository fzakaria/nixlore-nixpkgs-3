From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scikit-learn fails to build with MKL
Date: Fri, 15 Nov 2019 17:59:20 +0000
Message-ID: <72351.c554464425@nixpkgs.nixlore.dev>
In-Reply-To: <72351@nixpkgs.nixlore.dev>
References: <72351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72351#issuecomment-554464425
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, scikit-learn is breaking again when built with MKL--possibly due to https://github.com/NixOS/nixpkgs/commit/fa1e275f31f2937af227448372a83e05a8f8980f

Weirdly, I can't see the output of what test is failing: https://gist.githubusercontent.com/tbenst/2b4339ece0503d3b41a3813fd4985baa/raw/974594c0705806336fa8d5c830bdb84b1600f77c/gistfile1.txt
