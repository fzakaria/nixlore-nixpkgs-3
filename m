From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Mon, 18 Mar 2019 06:32:05 +0000
Message-ID: <57837.c473786657@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-473786657
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas It entirely replaces #56973. Just in the interest of rationalizing yet another chromium vaapi PR --- That PR is out of date, and as far as I know, didn't receive testing of each build output due to the long build times. On the other hand, this is using today's Chromium channel builds, I have tested the four important outputs, is simpler, and includes the ozone functionality. I'm hoping it's an easy merge so we can get this in and start iterating.
