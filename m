From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Force "dev" output in case of static builds
Date: Mon, 30 Mar 2020 22:52:22 +0000
Message-ID: <83793.c606293127@nixpkgs.nixlore.dev>
In-Reply-To: <83793@nixpkgs.nixlore.dev>
References: <83793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83793#issuecomment-606293127
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaelpj to be clear, that file does go in `dev`. I suppose we could have `dev` and `staticLibs` but I am not sure why we'd want that, to be honest. It is a good to be more precise on intent of course, but all of this (`dev` vs `out`, the propagation mechanism, etc.) is pretty loose on intent---I rather just not use propagated dependencies than some half-way thing.
