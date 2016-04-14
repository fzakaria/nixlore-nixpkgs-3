From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A sensible config.cache in our stdenv to speed up autoconf builds?
Date: Thu, 14 Apr 2016 13:38:21 +0000
Message-ID: <14586.c209945878@nixpkgs.nixlore.dev>
In-Reply-To: <14586@nixpkgs.nixlore.dev>
References: <14586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14586#issuecomment-209945878
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sabotage cache file is said to cut down 50% of tests, all of which look elementary.
I guess someone needs to implement a prototype for this feature and provide some numbers, or find some way to estimate how much time is being spent re-calculating the values we might think to cache.

I'd think, that with the number of builds, even minor savings would add up rather quickly.
