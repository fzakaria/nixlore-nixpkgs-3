From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cbatticon has no icon
Date: Sun, 12 Feb 2017 15:10:03 +0000
Message-ID: <21731.c279224629@nixpkgs.nixlore.dev>
In-Reply-To: <21731@nixpkgs.nixlore.dev>
References: <21731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21731#issuecomment-279224629
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does running cbatticon from a terminal says ?
On my machine, it complains about the "battery-low-ltr" (or "battery-low-charging-ltr" depending on wether my laptop is plugged or not) missing.
A quick web search seems to indicate that those icons don't exist anywhere (but their equivalent without "-ltr" suffix do), so this is probably an upstream bug.
