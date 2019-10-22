From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: add package set for graalpython 3.7
Date: Tue, 22 Oct 2019 10:35:46 +0000
Message-ID: <71441.c544900877@nixpkgs.nixlore.dev>
In-Reply-To: <71441@nixpkgs.nixlore.dev>
References: <71441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71441#issuecomment-544900877
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth while this was not ready yet I decided to get it in so it can incrementally be improved. In my previous comment I mentioned two items that need to be added to the derivation. 

If I am correct a graal build does not take much time, it just takes a lot of memory. What do you suggest, perform a new build specifically for graalpython, or add these two items always? Note the setup hook can be undesirable.
