From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Mon, 20 Nov 2017 21:03:32 +0000
Message-ID: <23518.c345831102@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-345831102
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I have tried a fresh vm with https://gist.github.com/layus/f5ad459f5a4e13be93fe8d86b51d46b7. I am unable to reproduce your bug, and everything works well. 
The vm may however provide a reference for comparison with your system.

In particular, when I made a shortcut to chromium, it was a shortcut to /run/current-system/.../chromium-browser.desktop and it launched chromium correctly. You could check that you do have the fix in your channel, and that you are using the right chromium (it may be installed only for your user, or only for the system). I last resort, you may find some kde/plasma gurus on irc.

I wish I could be more useful, but this is as far as I can go concerning plasma :-/.
