From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove desktopManagerHandlesLidAndPower
Date: Fri, 04 Sep 2015 14:59:48 +0000
Message-ID: <9642.c137759660@nixpkgs.nixlore.dev>
In-Reply-To: <9642@nixpkgs.nixlore.dev>
References: <9642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9642#issuecomment-137759660
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 the systemd-inhibit does run in the session. So I don't understand what doesn't work: it does inhibit, or not.

IT IS "disable logind power handling", and it's done in the X session. Doing it globally in logind extraConfig is a different thing.
