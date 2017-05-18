From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproj: enable tests, use bundled proj by default
Date: Thu, 18 May 2017 06:28:17 +0000
Message-ID: <25870.c302313187@nixpkgs.nixlore.dev>
In-Reply-To: <25870@nixpkgs.nixlore.dev>
References: <25870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25870#issuecomment-302313187
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I was using `pyproj` last week or so and found the conversion I was doing was not accurate enough. Maybe it was because we used it in combination with an unsupported version of `proj`? In any case, do you know which version of `proj` is bundled?
