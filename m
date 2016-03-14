From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure that we can evaluate the platform attribute of ocaml packages.
Date: Mon, 14 Mar 2016 10:31:32 +0000
Message-ID: <13897.c196245659@nixpkgs.nixlore.dev>
In-Reply-To: <13897@nixpkgs.nixlore.dev>
References: <13897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13897#issuecomment-196245659
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm the current patch was simple to make with a sed script, and it does not involve making sure that I am not adding false information.  Also, I recall that the platform attribute was used by hydra to build packages, so I preferred to go this way instead of the other.

If you prefer I can make the opposite patch.
