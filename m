From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 08:24:39 +0000
Message-ID: <33459.c355732237@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#issuecomment-355732237
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the PR again based on your comments.  I left out the two patches that are not really necessary.  I'm not really sure why the other patch is needed. I think it is the circular dependency problem described [here](https://github.com/macports/macports-ports/blob/master/net/libproxy/Portfile#L43).  That would explain why without it it fails to find JavaScriptCore (since that will be part of webkitgtk).
