From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sox: added enableLibpulseaudio option
Date: Fri, 24 Mar 2017 15:09:22 +0000
Message-ID: <24292.c289049724@nixpkgs.nixlore.dev>
In-Reply-To: <24292@nixpkgs.nixlore.dev>
References: <24292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24292#issuecomment-289049724
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. Just wondering whether it makes sense to introduce a global config.pulseSupport option which can be used by all packages -> then I was told that pulse is going to work with mplayer even without pulse support and that using flags would mean having binary cache misses. Imean there are many packages which can be compiled with gkt/qt (gentoo useflag like). The question is does it make sense to introduce/document such. -> will ask on mailinglist.
