From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/doc: Source links are broken, pointing at "release-19.09"
Date: Sun, 25 Aug 2019 22:44:52 +0000
Message-ID: <66917.c524670599@nixpkgs.nixlore.dev>
In-Reply-To: <66917@nixpkgs.nixlore.dev>
References: <66917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66917#issuecomment-524670599
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we don't really differentiate between released and unreleased. Those links just come from the revision field:

https://github.com/NixOS/nixpkgs/blob/86f31274eb5e26cdb9f062ac7cbf06514ead1491/doc/doc-support/lib-function-locations.nix#L60
