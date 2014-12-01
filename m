From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME 3.14
Date: Mon, 01 Dec 2014 11:10:49 +0000
Message-ID: <5192.c65050276@nixpkgs.nixlore.dev>
In-Reply-To: <5192@nixpkgs.nixlore.dev>
References: <5192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5192#issuecomment-65050276
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this approach of having GNOME compiled against NM 0.9.10.0, but the running daemon being 0.9.8.10 is not good. The GNOME shell applet does not show.

I'll try to work on 0.9.10.0 on current nixpkgs first.
