From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Thu, 08 Feb 2018 20:35:23 +0000
Message-ID: <31410.c364240138@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-364240138
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I added a small section to the release notes.

Previously the uid and gid were set in the service itself. Should I put it back in there? Does this also work around the possibility of overlapping ids?

EDIT: Just to clarify this: I added a cassandra user and group to `nixos/modules/misc/ids.nix`
