From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Wed, 06 Jun 2018 02:57:31 +0000
Message-ID: <41320.c394924366@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-394924366
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes if someone wants to undo the ```libbsd = netbsd.compat``` they are certainly welcome to. A few do build but mostly just ones using basic symbols like strlcpy. I still want to minimize libbsd usage in nixpkgs but it is obviously not a drop in replacement right now.
