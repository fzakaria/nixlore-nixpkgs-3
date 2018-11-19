From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: init at 2.8.3
Date: Mon, 19 Nov 2018 19:56:14 +0000
Message-ID: <50490.c440021818@nixpkgs.nixlore.dev>
In-Reply-To: <50490@nixpkgs.nixlore.dev>
References: <50490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50490#issuecomment-440021818
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh hey! nice to see the original author here :) (btw nice tool)

For you upstream I guess it's good to keep the wordlists as separate data. Plus it allows distro packagers to choose whether they want to ship it or not (or just a subset of it).
Our main issue for nixpkgs/nixos is not that it is separate, but more the size it adds if we decide to ship it along with the tool. 

Another random idea: ship the wordlists compressed (.txt.gz) and `zcat` them at runtime?
I don't know if it's even a practical idea in Go. Don't mind me if it's too far-fetched. :p
