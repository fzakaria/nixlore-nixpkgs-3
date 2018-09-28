From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.14.0 -> 2.15.0
Date: Fri, 28 Sep 2018 19:11:46 +0000
Message-ID: <47317.c425537649@nixpkgs.nixlore.dev>
In-Reply-To: <47317@nixpkgs.nixlore.dev>
References: <47317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47317#issuecomment-425537649
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the [sage upstream issue](https://trac.sagemath.org/ticket/26360). I suspect that might take a while. If anybody is looking forward to this arb upgrade, we can upgrade the nixpkgs package and pin the sage dependency. Since no package other than sage uses arb, I'm going to assume there is no hurry.
