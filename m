From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add dfhack
Date: Thu, 05 Nov 2015 21:59:58 +0000
Message-ID: <10800.c154208795@nixpkgs.nixlore.dev>
In-Reply-To: <10800@nixpkgs.nixlore.dev>
References: <10800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10800#issuecomment-154208795
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a first look it looks very nice. I don't like the "copy stuff to home" approach that much, but I didn't like that with vanilla dwarf fortress either. We should work against that at some point in the future.

Another thing that slightly bugs me is that dfhack is mixed with DwarfFortress. It might be worth to split them.

That said, I'm going to merge this if everything works (testing that now). My opinion is that it's better to have something working and polish it incrementally rather than working a long time without a visible result.
