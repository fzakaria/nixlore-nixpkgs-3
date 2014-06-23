From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjusting screen brightness in GNOME 3.12 causes endless password prompt loop
Date: Mon, 23 Jun 2014 18:46:56 +0000
Message-ID: <2908.c46885388@nixpkgs.nixlore.dev>
In-Reply-To: <2908@nixpkgs.nixlore.dev>
References: <2908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2908#issuecomment-46885388
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I see, that's because nixos-rebuild does not restart all services I guess. Maybe upower is not restarted (because gnome 3.12 needs a major version bump) or such.
Thanks for testing!
