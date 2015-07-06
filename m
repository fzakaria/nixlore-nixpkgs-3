From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitfs: init at 0.2.5.
Date: Mon, 06 Jul 2015 09:07:47 +0000
Message-ID: <8659.c118780342@nixpkgs.nixlore.dev>
In-Reply-To: <8659@nixpkgs.nixlore.dev>
References: <8659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8659#issuecomment-118780342
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then the required versions will be added in `python-packages.nix`, not in this package. Please remove this, in the future when it breaks, the old version will be added.
