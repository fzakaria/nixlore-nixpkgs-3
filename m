From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.sway-beta: module init (temporary until sway-beta becomes sway-1.0)
Date: Wed, 24 Oct 2018 21:25:24 +0000
Message-ID: <48916.c432833853@nixpkgs.nixlore.dev>
In-Reply-To: <48916@nixpkgs.nixlore.dev>
References: <48916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48916#issuecomment-432833853
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with the suggested changes, including the description, extraPackages, xwayland, etc. Though I have `rofi` the example text for `extraPackages`, I added `dmenu` by default so that the user might have a shot at doing something with the default `sway` config. (default `sway` without `dmenu` or `urxvt` can be a bit limiting.)
