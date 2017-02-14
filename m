From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: support Haskell Program Coverage (HPC)
Date: Tue, 14 Feb 2017 15:39:33 +0000
Message-ID: <22797.c279742415@nixpkgs.nixlore.dev>
In-Reply-To: <22797@nixpkgs.nixlore.dev>
References: <22797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22797#issuecomment-279742415
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer the clean solution, `enableFeature doCoverage "coverage"`. We can merge it to `staging`, which will delay it a little, but then re-builds don't matter much.
