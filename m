From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HiDPI support
Date: Sun, 17 Jul 2016 19:51:54 +0000
Message-ID: <12345.c233200383@nixpkgs.nixlore.dev>
In-Reply-To: <12345@nixpkgs.nixlore.dev>
References: <12345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12345#issuecomment-233200383
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no other way because those users (as I imagine) want those fonts as early as possible to see things properly on screen if errors occur. This means in initrd, and this means that we can't pull in all the available fonts. We can introduce some kind of auto-detection into `nixos-generate-config` though...

...but of course, it would be very nice to have another way to accomplish this! Still thinking...
