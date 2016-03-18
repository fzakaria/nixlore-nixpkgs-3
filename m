From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add hydraPlatform to all ocaml modules and ocaml versions.
Date: Fri, 18 Mar 2016 08:17:48 +0000
Message-ID: <13976.c198248009@nixpkgs.nixlore.dev>
In-Reply-To: <13976@nixpkgs.nixlore.dev>
References: <13976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13976#issuecomment-198248009
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing evaluation is fine. It is addressed by
d000bcd2706e3ee66cddc891cbdf13f5fed5169e which should have been applied
instead of #13897.

> This patch does that, it adds the hydraPlatforms information, such
> that we do not build where we do not intend to build

Please show which OCaml modules are built by hydra but should not be.

If there is no `recurseIntoAttrs`, Hydra does not build derivations in
embedded attribute sets.
