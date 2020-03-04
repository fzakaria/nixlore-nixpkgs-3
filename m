From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: 4.2.1 -> 4.3.0
Date: Wed, 04 Mar 2020 17:09:00 +0000
Message-ID: <81730.r368962806@nixpkgs.nixlore.dev>
In-Reply-To: <81730@nixpkgs.nixlore.dev>
References: <81730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81730#pullrequestreview-368962806
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi,

I have built and tested the update. Everything seems fine. nix-review is mostly happy (except for unityhub which is also broken in master due to invalid hash).

You should probably quote the homepage url in `meta.homepage` (c.f. [RFC45](https://github.com/NixOS/rfcs/pull/45) ).

Except for this minor update request, ok for me.
