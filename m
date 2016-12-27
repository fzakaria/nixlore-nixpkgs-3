From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: 3.5.9 -> 4.0
Date: Tue, 27 Dec 2016 09:33:07 +0000
Message-ID: <21430.c269300897@nixpkgs.nixlore.dev>
In-Reply-To: <21430@nixpkgs.nixlore.dev>
References: <21430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21430#issuecomment-269300897
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to keep both `awesome-4_0` and `awesome` as an alias. This allows people to request a specific version, so they are not affected once awesome-4.1 is released. (Which could come as a surprise to them and break their system.)

> I think we should probably drop 3.4, but am not a user. I suspect it is
old enough to not be receiving patches or updates, and users should be
updating anyway.

Agree.
