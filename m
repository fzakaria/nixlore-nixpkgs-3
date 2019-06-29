From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: apply systemd-stable 242 backports
Date: Sat, 29 Jun 2019 13:36:10 +0000
Message-ID: <63784.c506957540@nixpkgs.nixlore.dev>
In-Reply-To: <63784@nixpkgs.nixlore.dev>
References: <63784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63784#issuecomment-506957540
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/systemd/pull/29, updated `rev` to point to `nixos-v${version}` again.

I'm however not sure anymore if these should point to branch names (which change over time and, by that, make it hard to build again in the future), or tags (we'd then have to invent our own versioning scheme of backports), or just referencing commit ids.

Personally, I'd favour to point to commit ids, but don't want to start bikeshedding here.
