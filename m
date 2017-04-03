From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.4 -> 3.6.1
Date: Mon, 03 Apr 2017 14:40:18 +0000
Message-ID: <24589.c291163568@nixpkgs.nixlore.dev>
In-Reply-To: <24589@nixpkgs.nixlore.dev>
References: <24589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24589#issuecomment-291163568
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setSourceRoot` lets you set the soure root dynamically, if need be.

I think we typically want to use `fetchFromGitHub` because it's slightly more flexible (and robust to changes in the compression of generated archives, but that's less of a concern these days, at least with `gzip` compressed archives).
