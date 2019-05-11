From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leptonica: enable tests on non-darwin
Date: Sat, 11 May 2019 11:45:49 +0000
Message-ID: <61259.c491504069@nixpkgs.nixlore.dev>
In-Reply-To: <61259@nixpkgs.nixlore.dev>
References: <61259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61259#issuecomment-491504069
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting - on my macos 10.13 machine the tests *all* fail.

I wonder if https://github.com/DanBloomberg/leptonica/pull/431 might fix this for hydra. I tried it for my machine, no effect, but hydra's errors seem far more in that PR's vein.
