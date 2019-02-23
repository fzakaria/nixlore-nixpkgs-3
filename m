From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: `cmake-boot` fails to build on `staging-next`
Date: Sat, 23 Feb 2019 20:50:20 +0000
Message-ID: <56244.c466693052@nixpkgs.nixlore.dev>
In-Reply-To: <56244@nixpkgs.nixlore.dev>
References: <56244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56244#issuecomment-466693052
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cmake is probably bundling libuv now… there might be a flag to not do that
