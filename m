From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi won't work with intel hd graphics
Date: Fri, 26 Oct 2018 01:24:15 +0000
Message-ID: <48807.c433256137@nixpkgs.nixlore.dev>
In-Reply-To: <48807@nixpkgs.nixlore.dev>
References: <48807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48807#issuecomment-433256137
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not 100% sure it's about that but youtube videos in fullscreen tear like hell and even without fullscreen sometimes.

I had no problem with a older intel 3. gen (thinkpad x220) and a Pentium G4560 both igp. I didn't use 18.09 before so I assume something broke with that release.

Somehow the mesa driver is not linked to glibc-2.27 but instead to 2.25?

Do I understand the problem right? Will tomorow boot with a livecd of fedora or something to compare it. But it's nearly not bearable to watch youtube on that pc.
