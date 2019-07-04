From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging PeerTube
Date: Thu, 04 Jul 2019 08:02:58 +0000
Message-ID: <46987.c508383280@nixpkgs.nixlore.dev>
In-Reply-To: <46987@nixpkgs.nixlore.dev>
References: <46987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46987#issuecomment-508383280
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't go much further than using yarn2nix. The error is probably because there is a .git dependancy in the yarn.lock and yarn2nix is unable to parse it correctly.

Maybe since [this](https://github.com/moretea/yarn2nix/pull/92) was merged this could work now
