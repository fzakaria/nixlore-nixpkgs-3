From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: use ping/ping6 from the nix store
Date: Mon, 28 Mar 2016 03:06:04 +0000
Message-ID: <14242.c202211732@nixpkgs.nixlore.dev>
In-Reply-To: <14242@nixpkgs.nixlore.dev>
References: <14242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14242#issuecomment-202211732
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed from Travis, that this triggers a MASSIVE rebuild exercise, which takes too long for Travis to complete. Am I doing something wrong?

And if we are going to be rebuilding the whole thing anyway, it might make sense to upgrade to the latest version of nm anyway. Should I include that here or do you guys prefer a separate patch?
