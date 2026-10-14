From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Wed, 14 Oct 2026 15:41:08 +0000
Message-ID: <563493.rc4272958659@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#discussion_r4272958659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014154108.YOx2A2G65tRigW2zQLTfiewDHNWi08kb87xo0gTPseM@z>

> diff --git a/pkgs/development/python-modules/pydantic-monty/default.nix b/pkgs/development/python-modules/pydantic-monty/default.nix

Those should be 3 packages, even if it is a tiny bit silly and the wrapper package is near empty and the runtime package only has an executable.
