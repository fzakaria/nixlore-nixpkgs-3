From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use default OCaml compiler for Coq 8.4 and change default Coq to 8.6
Date: Sat, 04 Mar 2017 19:23:53 +0000
Message-ID: <23490.c284174650@nixpkgs.nixlore.dev>
In-Reply-To: <23490@nixpkgs.nixlore.dev>
References: <23490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23490#issuecomment-284174650
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Coq 8.4, I think it is better to actually pin the OCaml version (to 4.02), as it does not work with more recent ones.
