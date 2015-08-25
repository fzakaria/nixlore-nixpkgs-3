From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing a stdenv for an entire nixpkgs set
Date: Tue, 25 Aug 2015 15:39:00 +0000
Message-ID: <9443.c134633162@nixpkgs.nixlore.dev>
In-Reply-To: <9443@nixpkgs.nixlore.dev>
References: <9443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9443#issuecomment-134633162
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try `pkgs.overridePackages`, not sure it's good for stdenv replacement.
