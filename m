From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] coq_HEAD, coqPackages_8_4: remove
Date: Sat, 02 Dec 2017 10:43:20 +0000
Message-ID: <32250.c348683716@nixpkgs.nixlore.dev>
In-Reply-To: <32250@nixpkgs.nixlore.dev>
References: <32250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32250#issuecomment-348683716
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool 👍 

Note that UniMath builds with Coq 8.6 / 8.7, so the package could be updated instead of being removed (but it can also be reintroduced later on by anyone wanting to, it doesn't have to be in this PR).
Similarly, parts of Fiat build with 8.6 / 8.7 but parts are also still locked into 8.4 and I guess the right move in that case is indeed to remove the package.
