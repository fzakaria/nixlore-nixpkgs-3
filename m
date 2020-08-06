From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Thu, 06 Aug 2020 07:47:21 +0000
Message-ID: <88488.c669769024@nixpkgs.nixlore.dev>
In-Reply-To: <88488@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#issuecomment-669769024
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Binary cache was mentioned in the other builds PR, would running the manual builds on master and staging as an hourly cron job and pushing to the cache address the rebuild concerns?
> 
> This would not be even necessary. We could a cachix signing key that would just upload the manual on every push to master.

There might be one problem with approach though:

https://github.com/NixOS/nixpkgs/pull/94658#issuecomment-669768239
