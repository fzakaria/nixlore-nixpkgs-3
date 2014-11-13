From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Matching hspec-hspec2
Date: Thu, 13 Nov 2014 09:14:40 +0000
Message-ID: <4958.c62862251@nixpkgs.nixlore.dev>
In-Reply-To: <4958@nixpkgs.nixlore.dev>
References: <4958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4958#issuecomment-62862251
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to travis, a lot of rebuilding, and some breakage (although the breakage doesn't seem directly related to this change). I recommend trying to run the big nix-build command given by travis, or nox-review, to get a better idea of the changes. Or have hydra build it (it still is the best way to get clear build results).
