From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gup: new package
Date: Sat, 05 Sep 2015 11:15:46 +0000
Message-ID: <9653.c137943946@nixpkgs.nixlore.dev>
In-Reply-To: <9653@nixpkgs.nixlore.dev>
References: <9653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9653#issuecomment-137943946
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've force-pushed a new version, which wraps the upstream derivation via a symlink, which should make the actual package evaluate fine for `nix-env -q` now. I've now split it into two commits; the first is to introduce a new wrapper function in build-support for wrapping external / upstream derivations.
