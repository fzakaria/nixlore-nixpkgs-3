From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Sat, 23 Feb 2019 20:47:02 +0000
Message-ID: <29661.c466692681@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-466692681
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just tried it and it works fine. I added a few compiler flags and I was able to build the xeus-cling jupyter kernel with it. It takes really long to build though, about 2h on my laptop. The result is here: https://github.com/tweag/jupyterWith . The cling-related files are here: https://github.com/tweag/jupyterWith/tree/master/kernels/xeus-cling .
