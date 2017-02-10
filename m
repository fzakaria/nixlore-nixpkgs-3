From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: update default cases from KDM/KDE4 to SDDM/KDE5
Date: Fri, 10 Feb 2017 22:04:03 +0000
Message-ID: <22610.c279078816@nixpkgs.nixlore.dev>
In-Reply-To: <22610@nixpkgs.nixlore.dev>
References: <22610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22610#issuecomment-279078816
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a conflict between screen flipping, g-sync and the OpenGL compositor; if all three are enabled it doesn't work. Oddly enough, disabling flipping does not cause tearing.

@Baughn The compositor should be able to prevent tearing on its own. As far as G-Sync, you can set window-specific rules to disable the compositor when certain applications are open (assuming you don't need it enabled all the time).
