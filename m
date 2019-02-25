From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Mon, 25 Feb 2019 02:14:12 +0000
Message-ID: <56281.c466848119@nixpkgs.nixlore.dev>
In-Reply-To: <56281@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#issuecomment-466848119
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle this looks fine to me, but it clutters Nixpkgs with numerous patches and special-case attributes that are going to be a pain in the ass to maintain. Who is going to be responsible for maintaining those?
