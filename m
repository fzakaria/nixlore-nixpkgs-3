From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipython: add darwin-specific dependencies
Date: Wed, 07 Oct 2015 06:41:22 +0000
Message-ID: <10250.c146091720@nixpkgs.nixlore.dev>
In-Reply-To: <10250@nixpkgs.nixlore.dev>
References: <10250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10250#issuecomment-146091720
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`appnope` only builds on darwin, so I've added that to its meta.platforms. `gnureadline` claims to work cross-platform, so it should be fine.

I've also removed the `linux` platform from `pathpy`, as the project works on windows (so surely it works cross-unix too).

/cc @bjornfor @FRidh
