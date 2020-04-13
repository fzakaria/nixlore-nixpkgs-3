From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi blanks display after a few minutes idle
Date: Mon, 13 Apr 2020 08:17:06 +0000
Message-ID: <61719.c612802314@nixpkgs.nixlore.dev>
In-Reply-To: <61719@nixpkgs.nixlore.dev>
References: <61719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61719#issuecomment-612802314
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I had the same issue using kore (the remote android app), and I could have sworn waking the screen worked in the past, but then I saw this post: https://forum.kodi.tv/showthread.php?tid=342934.

Long story short, I set xfce to never blank/shut the screen in the power saving options, and enabled it in kore (in power saving options as well), and now I can wake the screen.

I tested it also with my xbox controller, to ensure it was the same issue. Funny thing is moving up/down does not unlock the screen, but pressing a button does, so I hope this does the trick for you.
