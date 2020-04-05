From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 4.0.12 -> 4.2.5
Date: Sun, 05 Apr 2020 10:11:37 +0000
Message-ID: <84320.c609392017@nixpkgs.nixlore.dev>
In-Reply-To: <84320@nixpkgs.nixlore.dev>
References: <84320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84320#issuecomment-609392017
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why two Python 3 scons versions? I don't think we should do that. Have only one. I also suggest splitting the whole scons change into a separate PR.

mongodb 4.2 seems to need a scons version that was built by a python3 interpreter. The current version seems to be built by python 2.7, see [https://github.com/NixOS/nixpkgs/blob/9ec439e009098b3132848c525a033a602f74faed/pkgs/development/tools/build-managers/scons/common.nix](url)

I can split that into a separate PR, no problem.
