From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Licence fixes
Date: Fri, 16 Nov 2018 19:39:08 +0000
Message-ID: <50464.c439504122@nixpkgs.nixlore.dev>
In-Reply-To: <50464@nixpkgs.nixlore.dev>
References: <50464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50464#issuecomment-439504122
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(NPOSL is not unfree)
I added the whole OSL family of licenses. Granted OSL-2.1 and OSL-3 are the most likely to be used but since NPOSL is a current (non-obsolete) license and SPDX id it's virtually free to keep it available for new additions to nixpkgs that might look for it.
But otherwise I agree `licenses.nix` doesn't need to contain every SPDX ids possible so not against this.
