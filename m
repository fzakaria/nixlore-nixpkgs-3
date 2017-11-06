From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include Tensorflow C++ Artifacts
Date: Mon, 06 Nov 2017 03:32:27 +0000
Message-ID: <31046.c342037829@nixpkgs.nixlore.dev>
In-Reply-To: <31046@nixpkgs.nixlore.dev>
References: <31046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31046#issuecomment-342037829
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai All you have to do to get the best TF for your GPU is override the `cudaCapabilities` passed to the TF derivation. That captures all of the GPU-specific stuff.
