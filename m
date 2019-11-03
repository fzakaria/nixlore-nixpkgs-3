From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.7 -> 3.4.8, addressing CVE-2019-14491, CVE-2019-14492 & CVE-2019-15939
Date: Sun, 03 Nov 2019 09:07:31 +0000
Message-ID: <72625.c549117702@nixpkgs.nixlore.dev>
In-Reply-To: <72625@nixpkgs.nixlore.dev>
References: <72625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72625#issuecomment-549117702
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aiming this at staging because I don't have the capacity to build all the reverse dependencies, of which there are ~250 by my count.

Whether you have the capacity to test or not is irrelevant for the target branch. We have to find out one way or another. In this case I suggest to simply target master as its not such a big build and you get faster feedback.
