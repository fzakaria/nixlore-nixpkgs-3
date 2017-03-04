From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jekyll: 3.0.1 -> 3.4.1
Date: Sat, 04 Mar 2017 03:33:22 +0000
Message-ID: <23471.c284123961@nixpkgs.nixlore.dev>
In-Reply-To: <23471@nixpkgs.nixlore.dev>
References: <23471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23471#issuecomment-284123961
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM – I don't immediately see a better way to handle the bundler issue. The fact that `jekyll new` now generates its own `Gemfile` makes things a little complicated for NixOS – but at least with this solution the basic tutorials for building a new site with default plugins will work. Maybe one day, commonly-used plugins could be optional arguments to the nix expression…?
