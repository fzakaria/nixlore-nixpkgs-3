From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Thu, 24 Oct 2019 13:45:00 +0000
Message-ID: <71092.r306584944@nixpkgs.nixlore.dev>
In-Reply-To: <71092@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#pullrequestreview-306584944
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@roberth Thanks for updating this.  This looks good.

I think this should be able to be merged as-is.  However, I'm still not 100% sure how the `eval` and `build` functions are supposed to be used.  Maybe you're using them on the upstream `arion` repo?  Are they meant to be used by normal nix users (people other than you and Domen)?

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
