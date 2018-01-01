From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Update a bunch (148+) of homepages (permanent redirect problems as found by repology)
Date: Mon, 01 Jan 2018 16:17:28 +0000
Message-ID: <33263.c354661613@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263#issuecomment-354661613
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat w.r.t. the edge case here, right now it runs `nix-instantiate . -A stdenv`. Should I change this to `nix-instantiate . -A stdenv.out`?
