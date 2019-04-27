From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin_x11 crashes when switching virtual desktop
Date: Sat, 27 Apr 2019 11:03:58 +0000
Message-ID: <60312.c487276511@nixpkgs.nixlore.dev>
In-Reply-To: <60312@nixpkgs.nixlore.dev>
References: <60312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60312#issuecomment-487276511
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I now tried using a bit older commits in nixos-unstable and rebooting to that system, but now KDE is even more broken. System settings -> Virtual desktops says: "The shared library was not found. Possible reasons: An error occurred during your last KDE upgrade leaving an orphaned control module. ...".

So, perhaps it's not a good idea to go back and forth over different KDE versions?

Any other ideas how to find what has broken it?
