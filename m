From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2 and libxslt: build against python3 by default
Date: Wed, 30 Oct 2019 23:51:57 +0000
Message-ID: <63174.c548159883@nixpkgs.nixlore.dev>
In-Reply-To: <63174@nixpkgs.nixlore.dev>
References: <63174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63174#issuecomment-548159883
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that seems to have come from https://bugzilla.opensuse.org/show_bug.cgi?id=1065270. It is definitely better but as https://bugzilla.gnome.org/show_bug.cgi?id=789714#c4 says, it is just a hack for broken libxml2. I wonder why is this not considered a critical security vulnerability.

It seems upstream doesn't find it concerning
* https://gitlab.gnome.org/GNOME/libxml2/issues/12
