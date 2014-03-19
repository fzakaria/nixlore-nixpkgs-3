From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update VirtualBox (and implicitly VirtualBox Guest Additions) to 4.3.6 a...
Date: Wed, 19 Mar 2014 22:21:52 +0000
Message-ID: <1637.c38114704@nixpkgs.nixlore.dev>
In-Reply-To: <1637@nixpkgs.nixlore.dev>
References: <1637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1637#issuecomment-38114704
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So before we can merge this, we need to have vbox version detection in nixops and apply @crackleware's patch when vbox is new enough. Is anyone here working on vbox detection? Bringing in @edolstra and @rbvermaa
