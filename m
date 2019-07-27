From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3llo: init at 0.3.0
Date: Sat, 27 Jul 2019 12:28:27 +0000
Message-ID: <65370.c515680479@nixpkgs.nixlore.dev>
In-Reply-To: <65370@nixpkgs.nixlore.dev>
References: <65370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65370#issuecomment-515680479
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can just make it "3llo" in all-packages.nix.

But isn't that counter-intuitive when you want to add a bunch of packages like `with pkgs; [ foo bar ]` where you'd have to reference `3llo` with `pkgs."3llo"`? (I'm surprised that `nix-build -A 3llo` would work btw).
