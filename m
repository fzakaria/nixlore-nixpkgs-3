From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gogs: init at 20160304-d57a2b9
Date: Mon, 29 Feb 2016 16:35:13 +0000
Message-ID: <13566.c190279764@nixpkgs.nixlore.dev>
In-Reply-To: <13566@nixpkgs.nixlore.dev>
References: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566#issuecomment-190279764
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich Oh sorry I didn't get it for the commit message. Updated.

About the `goPackages`, that's the doubt/question I have in the _Dependencies_ part of my PR message; I used go2nix to generate this derivation but it makes a single derivation for the Gogs package and all its dependencies at an exact version merged together, instead of a shared dependencies tree like in `goPackages`. I'm aware of no tooling to do this yet, and doing it manually would take much time, both now and eveytime we update Gogs (compared to the current fully automated `update-gogs-definition` script).
