From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Performance improvements
Date: Wed, 24 Apr 2019 03:25:59 +0000
Message-ID: <59756.c486052793@nixpkgs.nixlore.dev>
In-Reply-To: <59756@nixpkgs.nixlore.dev>
References: <59756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59756#issuecomment-486052793
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tomorrow I'll generate some flame graphs for comparison, but according to the performance report in the Checks tab, this is very promising. Some highlights:

 - function calls are reduced by ~1 million, 
 - 83 mb cut off the heap
 - 4.5 million fewer lookups

Nicely done!
