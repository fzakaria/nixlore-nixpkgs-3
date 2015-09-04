From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove desktopManagerHandlesLidAndPower
Date: Fri, 04 Sep 2015 09:48:42 +0000
Message-ID: <9642.c137692483@nixpkgs.nixlore.dev>
In-Reply-To: <9642@nixpkgs.nixlore.dev>
References: <9642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9642#issuecomment-137692483
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat `dontHandleLidAndPower` doesn't make sense for DE not handling power... because if a DE doesn't handle it, systemd should do it as it is now
