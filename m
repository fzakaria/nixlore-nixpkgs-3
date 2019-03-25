From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hfsevents fails to build on darwin
Date: Mon, 25 Mar 2019 13:05:43 +0000
Message-ID: <58028.c476187377@nixpkgs.nixlore.dev>
In-Reply-To: <58028@nixpkgs.nixlore.dev>
References: <58028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58028#issuecomment-476187377
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb, I don't think we'll re-generate `hackage-packages.nix` on the release branch any time soon, so manually submitted changes there are probably the way to go. I might do a complete update at some point in the future, but I can't say for sure. Updating a branch that's supposed to be stable is a lot of work.
