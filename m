From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Thu, 31 Dec 2026 00:45:13 +0000
Message-ID: <582923.rc5104641610@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.1b9e2e2d65f4@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.1b9e2e2d65f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r5104641610
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231004513.M8C0hZ_THJ80q-DkrPNho5Jo0R33IOfT-wsaGO1Nin0@z>

> diff --git a/pkgs/development/python-modules/fair-async-rlock/default.nix b/pkgs/development/python-modules/fair-async-rlock/default.nix

I suggest using `fetchPypi` in that case.
