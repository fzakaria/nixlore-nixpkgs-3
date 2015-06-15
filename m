From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Mon, 15 Jun 2015 16:19:32 +0000
Message-ID: <7659.c112125231@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-112125231
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is that same divergence problem narrowed down a bit https://github.com/Ericson2314/nixpkgs/commit/a11db14020f96a73a9a1d91f48c4294a7cfdd92b . I think it could be a real issue that `pkgsOrig` is fixed with itself, in that that means that overrides may not be depended upon by other pkgs in all cases.
