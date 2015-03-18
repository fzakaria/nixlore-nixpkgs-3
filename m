From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] if users.mutableUsers is false, require root password to be set
Date: Wed, 18 Mar 2015 15:37:44 +0000
Message-ID: <5329.c83023869@nixpkgs.nixlore.dev>
In-Reply-To: <5329@nixpkgs.nixlore.dev>
References: <5329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5329#issuecomment-83023869
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 9bc8bcb only fixes the issue at NixOS installation phase. This PR also included a fix in `nixos/modules/config/users-groups.nix`, why was that part omitted ?
I've just set `users.mutableUsers = false` on an already installed NixOS and now I can't log in anymore...
