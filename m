From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clementine bugfix and enhancements
Date: Wed, 20 Aug 2014 11:14:03 +0000
Message-ID: <3624.c52762052@nixpkgs.nixlore.dev>
In-Reply-To: <3624@nixpkgs.nixlore.dev>
References: <3624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3624#issuecomment-52762052
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, yeah I was confused about the licensing as well. They are all LPGL2. So it might be worth putting those in by default. Also it may be worth depending on gstreamer+plugins from gst_1_all so that clementine has the non legacy plugins.

Fair point regarding the pulseaudio support, if clementine depends on good then they aren't necessary.

I'm going to close this pull request and open up a new one to fix the segfault - the first commit which I should not have squashed with the rest. :)
