From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Use CA bundle in nix default profile by default
Date: Fri, 10 Mar 2017 20:43:06 +0000
Message-ID: <23723.c285779310@nixpkgs.nixlore.dev>
In-Reply-To: <23723@nixpkgs.nixlore.dev>
References: <23723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23723#issuecomment-285779310
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really, no. This is for cases where the env var isn't set at all. If it is, nix indeed overrides the default cert path already.
