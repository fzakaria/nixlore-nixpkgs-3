From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousam: package broken
Date: Wed, 23 Dec 2026 00:43:23 +0000
Message-ID: <606118.c7973807215@nixpkgs.nixlore.dev>
In-Reply-To: <606118@nixpkgs.nixlore.dev>
References: <606118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606118#issuecomment-7973807215
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you Lucas. I went to Preferences -> Advanced and clicked Reset to Default. I then added a city and it works now. Except all the buttons except the Hamburger Menu (Compact Mode, Locations, Air Quality Components) still miss the icon, and all the other buttons (Tomorrow/Weekly, Hourly/Wind/Precipitation) don't work at all.

`gsettings get io.github.amit9838.mousam added-cities` returns
No such schema “io.github.amit9838.mousam”

I think the misbehavior might be related to GNOME components as I also have the Collision app that has glitches and the Metadata Cleaner app also used to misbehave in the past. It seems to be related to GNOME components somehow.
