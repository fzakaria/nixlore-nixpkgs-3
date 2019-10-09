From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-1909: brief package version changes
Date: Wed, 09 Oct 2019 18:02:20 +0000
Message-ID: <70873.c540118638@nixpkgs.nixlore.dev>
In-Reply-To: <70873@nixpkgs.nixlore.dev>
References: <70873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70873#issuecomment-540118638
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

may want to mention that `setuptools` is no longer propagated by default in python packages. Reduces closure size. Not sure if it's a "core" change though
