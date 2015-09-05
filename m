From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gup: new package
Date: Sat, 05 Sep 2015 11:24:49 +0000
Message-ID: <9653.c137945093@nixpkgs.nixlore.dev>
In-Reply-To: <9653@nixpkgs.nixlore.dev>
References: <9653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9653#issuecomment-137945093
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like that still doesn't work - it got past `nix-env`, but now it's unable to calculate `nix-env -qaP --drv-path` without fully evaluating all the attributes of the package. Is there anything I can do, or is it just not possible to have any part of a derivation be fetched externally?
