From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dask: 2.2.0 -> 2.5.2, distributed: 2.4.0 -> 2.5.2, dask-ml: 0.11.0 -> 1.0.0, dask-jobqueue: 0.4.1 -> 0.7.0
Date: Thu, 17 Oct 2019 12:44:14 +0000
Message-ID: <71141.c543156852@nixpkgs.nixlore.dev>
In-Reply-To: <71141@nixpkgs.nixlore.dev>
References: <71141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71141#issuecomment-543156852
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apologies, one more commit style change suggestion: `distributed: 2.4.0->2.5.2` to `distributed: 2.4.0 -> 2.5.2` (check the git commit log of nixpkgs for other examples). LGTM otherwise, thanks!

Even better, prefix with the package set so it is an actual attribute path. That way the bot can pick it up.
