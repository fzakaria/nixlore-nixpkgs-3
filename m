From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes with multiple monitors
Date: Sat, 24 Jun 2017 12:49:51 +0000
Message-ID: <26791.c310836720@nixpkgs.nixlore.dev>
In-Reply-To: <26791@nixpkgs.nixlore.dev>
References: <26791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26791#issuecomment-310836720
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is caused by having multiple displays. If I unplug my second display, SDDM works correctly.

SDDM also works correctly if I upgrade from Qt 5.8 to Qt 5.9, so I will have to push that branch to master soon.
