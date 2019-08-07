From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting CPU freq has no effect
Date: Wed, 07 Aug 2019 16:10:16 +0000
Message-ID: <66278.c519165060@nixpkgs.nixlore.dev>
In-Reply-To: <66278@nixpkgs.nixlore.dev>
References: <66278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66278#issuecomment-519165060
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with a i7-7500U (2.70GHz base freq, 3.50GHz turbo boost).

11% -> 400 MHz (min freq)
20% -> 700 MHz
40% -> 1400 MHz
60% -> 2100 MHz
80% -> 2800 MHz
100% -> 2630 - 2750 MHz (base freq)

I think it should be documented somewhere which CPUs support that. I havn't found anything on the internet. Probably in the linux kernel doc.

So, can someone confirm that i'm right that lower-end Intel CPUs don't support this or is it a bug that we can fix?
