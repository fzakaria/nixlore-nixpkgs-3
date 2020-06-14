From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-tmpfiles /tmp cleanup surprises applications and cannot easily be overridden
Date: Sun, 14 Jun 2020 12:40:29 +0000
Message-ID: <86600.c643761407@nixpkgs.nixlore.dev>
In-Reply-To: <86600@nixpkgs.nixlore.dev>
References: <86600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86600#issuecomment-643761407
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can't change your applications, I propose the same workaround as suggested in https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-623940109 would apply here (but with `tmp.conf`, of course).

Fedora does ship the same `tmp.conf` - so the same surprising behaviour should be expected there, too - I don't see much of a reason to patch it downstream the debian way.
