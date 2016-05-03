From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsecurity: drop support for stable versions
Date: Tue, 03 May 2016 20:46:43 +0000
Message-ID: <15190.c216659383@nixpkgs.nixlore.dev>
In-Reply-To: <15190@nixpkgs.nixlore.dev>
References: <15190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15190#issuecomment-216659383
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it would be nice to at least also support LTS, but ... I hope we can make it convenient enough to setup locally that those who need it can do so without _too_ much hassle.

I will push a friendlier variant, that throws an exception instead of outright removing everything, as it occurred to me that I'd already done that for 3.14.
