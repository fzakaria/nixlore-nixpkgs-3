From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider building unfreeRedistributable Packages
Date: Tue, 01 Feb 2022 20:52:44 +0000
Message-ID: <83884.c1027275822@nixpkgs.nixlore.dev>
In-Reply-To: <83884@nixpkgs.nixlore.dev>
References: <83884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83884#issuecomment-1027275822
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having unfree packages built and cached somewhere is absolutely essential for doing any kind of machine learning on NixOS, as everything that relates to CUDA is marked unfree. And the builds of these packages are really quite onerous for end-users, eg. `tensorflowWithCuda` takes 80 CPU-hours to build.
