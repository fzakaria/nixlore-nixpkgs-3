From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Teams shows blank window
Date: Wed, 06 May 2020 10:55:26 +0000
Message-ID: <87069.c624579731@nixpkgs.nixlore.dev>
In-Reply-To: <87069@nixpkgs.nixlore.dev>
References: <87069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87069#issuecomment-624579731
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out the only teams icons are in share/pixmaps and opt/teams/share.

I have to stop now, will reboot and check again tonight, perhaps the opt needs a restart. Another option may be to move the install target from $out/opt to $out
