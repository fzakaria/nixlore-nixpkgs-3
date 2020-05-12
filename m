From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipget: 0.3.2 -> 0.6.0
Date: Tue, 12 May 2020 00:52:42 +0000
Message-ID: <87619.c627043566@nixpkgs.nixlore.dev>
In-Reply-To: <87619@nixpkgs.nixlore.dev>
References: <87619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87619#issuecomment-627043566
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a better solution by using `buildGoModule` instead of `buildGoPackage`. I also added myself as a maintainer for this package.
