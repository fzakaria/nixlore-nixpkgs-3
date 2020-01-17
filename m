From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Fri, 17 Jan 2020 15:27:32 +0000
Message-ID: <77853.c575671749@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-575671749
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that switching to user service is required to get some of the functionality of spotifyd to work. But for us that does not use that functionality, I guess this change is slightly bad for security? Would it make sense to have an option to not run spotifyd as a user service? (Otherwise, I could of course write my own service.)

Also, I remember that the last attempt of adding the dbus features caused problems for spotifyd when X11 is not present (for example, on my headless Raspberry Pi where I run spotifyd as a Spotify Connect client). Currently compiling, will report how it works out this time.
