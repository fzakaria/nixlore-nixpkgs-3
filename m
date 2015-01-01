From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: When generating /etc/fstab, ZFS and NFS filesystems shouldn't be checked
Date: Thu, 01 Jan 2015 14:37:48 +0000
Message-ID: <5499.c68488001@nixpkgs.nixlore.dev>
In-Reply-To: <5499@nixpkgs.nixlore.dev>
References: <5499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5499#issuecomment-68488001
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ok, but the expression is starting to get unwieldy. Would you mind moving it to a `let checkPhase=...` and maybe others too? Perhaps using a list of filesystems to skip?
