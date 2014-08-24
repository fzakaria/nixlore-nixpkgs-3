From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ids: Add service user ids
Date: Sun, 24 Aug 2014 12:05:06 +0000
Message-ID: <3746.c53190175@nixpkgs.nixlore.dev>
In-Reply-To: <3746@nixpkgs.nixlore.dev>
References: <3746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3746#issuecomment-53190175
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that 1a75958be52f5c2f062ace0935c1a2d43c8f7f55 (in the staging branch) removes the need to specify UIDs, even with `mutableUsers = false`.
