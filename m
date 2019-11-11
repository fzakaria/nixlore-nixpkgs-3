From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.2.19 -> 0.2.20 (mpris enabled)
Date: Mon, 11 Nov 2019 16:01:49 +0000
Message-ID: <73042.c552503936@nixpkgs.nixlore.dev>
In-Reply-To: <73042@nixpkgs.nixlore.dev>
References: <73042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73042#issuecomment-552503936
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick fix, we could encode spotifyd version in the cache directory name? Instead of `/var/cache/spotifyd`, it would be `/var/cache/spotifyd-0.2.20`
