From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improvements to the clementine package.
Date: Tue, 05 May 2015 02:11:06 +0000
Message-ID: <7640.c98905952@nixpkgs.nixlore.dev>
In-Reply-To: <7640@nixpkgs.nixlore.dev>
References: <7640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7640#issuecomment-98905952
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed Spotify support in 256a372. As I suspected, it is possible to build the Spotify blob separately from Clementine. I assumed it would be, since upstream distributes the blob separately (the blob isn't unfree, just libspotify). I have even tested it, and everything works as it should.
