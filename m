From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Mon, 12 Mar 2018 21:56:47 +0000
Message-ID: <36882.c372476344@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-372476344
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aristidb No, `stateVersion` should be used for state, e.g. a postgres database default version update. If we were to use `stateVersion` for this, all current users wouldn't profit from this new default, because `stateVersion` should never be changed really.
