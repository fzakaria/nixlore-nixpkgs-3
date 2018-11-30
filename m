From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromiumOzone: init new chromium derivative package for Wayland
Date: Fri, 30 Nov 2018 11:22:50 +0000
Message-ID: <50486.c443174621@nixpkgs.nixlore.dev>
In-Reply-To: <50486@nixpkgs.nixlore.dev>
References: <50486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50486#issuecomment-443174621
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone watching, this is now producing working builds of Chromium. (It doesn't handle high DPI well right now, just as a heads up).

Thanks to @Mic92 for getting me pointed in the right direction with regards to GL handling.

I need to test the regular Chromium builds to make sure I didn't regress anything, otherwise this can be reviewed...
