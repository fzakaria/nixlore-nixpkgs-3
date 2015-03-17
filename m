From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlsdate doesn't build on x86_64-darwin
Date: Tue, 17 Mar 2015 21:06:56 +0000
Message-ID: <6600.c82601126@nixpkgs.nixlore.dev>
In-Reply-To: <6600@nixpkgs.nixlore.dev>
References: <6600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6600#issuecomment-82601126
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to http://stackoverflow.com/questions/5167269/clock-gettime-alternative-in-mac-os-x, darwin doesn't provide `clock_gettime`, though there appear to be workarounds we could use if someone needs `tlsdate` on darwin.
