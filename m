From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate: Use systemd timer instead of cron
Date: Mon, 26 May 2014 20:47:13 +0000
Message-ID: <2758.c44217146@nixpkgs.nixlore.dev>
In-Reply-To: <2758@nixpkgs.nixlore.dev>
References: <2758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2758#issuecomment-44217146
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Myeah... on the other hand, my laptop and I'm guessing most computers are typically in standby at night.
I'll make it accept both fixed and relative times, and I'm also looking at mlocate which is more efficent.

In general we may want to have a service like Mac's Power Nap/Intel's Rapid Connect which does maintenance during sleep periods. I wonder how we'd configure such a thing so it automatically runs only the needed services.
