From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: major updates
Date: Thu, 31 Oct 2019 15:41:36 +0000
Message-ID: <71893.c548436975@nixpkgs.nixlore.dev>
In-Reply-To: <71893@nixpkgs.nixlore.dev>
References: <71893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71893#issuecomment-548436975
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh can we check if the bumped packages build after bumping?

At least aeb63f40dd11157dc41f1f773abafe6f2666ac16 seems to reliably break the `bpython` build for me - I have a strong feeling we should at least check direct package breakages, and ping maintainers.

Adressed in https://github.com/NixOS/nixpkgs/pull/72371.
