From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Google hangouts: Bump to 5.4.2.0
Date: Tue, 08 Jul 2014 20:52:51 +0000
Message-ID: <3213.c48398025@nixpkgs.nixlore.dev>
In-Reply-To: <3213@nixpkgs.nixlore.dev>
References: <3213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3213#issuecomment-48398025
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
- Confirmed not working for v35, but not making it hang either.
- for v37, I removed the enableGoogleTalkPlugin override and I got a nicely working Chromium with Google Talk Video support. It seems to be using HTML5, at least I had to give permission to use the cam and mike.

So :point_right: the chromium wrapper for dev and up should ignore the google talk plugin setting.
