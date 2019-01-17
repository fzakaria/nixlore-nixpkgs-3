From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.30.3 -> 3.30.4
Date: Thu, 17 Jan 2019 23:18:01 +0000
Message-ID: <54222.c455368212@nixpkgs.nixlore.dev>
In-Reply-To: <54222@nixpkgs.nixlore.dev>
References: <54222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54222#issuecomment-455368212
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog:

Evolution-Data-Server 3.30.4 2019-01-07
---------------------------------------

Bug Fixes:
	I#68 - WebDAV registry backend Refresh can remove existing sources (Milan Crha)
	M!7 - [CalDAV] Perform free-busy-query on the correct principal (Jamie McClymont)
	M!8 - [CalDAV] Invert success value of schedule outbox free_busy (Jamie McClymont)

Miscellaneous:
	Correct developer documentation of some EBook asynchronous API (Milan Crha)
	Crash on meeting cancellation receive in local calendar (Milan Crha)
	Fix few memory leaks in calendar backends (Milan Crha)
