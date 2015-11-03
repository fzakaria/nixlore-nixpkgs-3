From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlist interface scan sometimes reports print allocation error
Date: Tue, 03 Nov 2015 10:42:53 +0000
Message-ID: <10803.c153311847@nixpkgs.nixlore.dev>
In-Reply-To: <10803@nixpkgs.nixlore.dev>
References: <10803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10803#issuecomment-153311847
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea `iwlist interface scan` does work most of time. But sometimes it has repeated failures. How many cells does your scan return? There were bug reports saying that it has to do with lots of access points 100ish? Mine was 47 at the time it worked.

What does your `iw interface scan` do? It works out of the box on the live cd.
