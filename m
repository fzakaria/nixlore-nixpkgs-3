From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: improve usability
Date: Sun, 21 Jul 2019 19:14:53 +0000
Message-ID: <65213.c513580015@nixpkgs.nixlore.dev>
In-Reply-To: <65213@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213#issuecomment-513580015
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this collides with the derivations which have a static output. (but there are only 3 of them https://search.nix.gsc.io/?q=outputs.*static&i=nope&files=&repos=)

I don't follow, why would an attribute in `stdenv` collide with an output of a derivation? If this is the case, why don't we get collisions from `stdenv.lib`?
