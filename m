From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Mon, 13 May 2019 12:22:08 +0000
Message-ID: <60664.c491800072@nixpkgs.nixlore.dev>
In-Reply-To: <60664@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#issuecomment-491800072
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: did the force push after the comment

Force pushed update to 9.0.2. **TODO: I have not thoroughly checked for breakage and at least mkRunline probably needs to be updated to support the new (ip address + port) debug config scheme as opposed to just the port.**

I have also suffixed the `name` attribute with `-bin`, and fixed a typo in headless-01.nix `./nixpkgs` -> `./nixpkgs.nix` from the previous force push. (I should run tests automatically before pushing...)
