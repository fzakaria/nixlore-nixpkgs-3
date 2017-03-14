From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Started udev Wait for Complete Device Initialization (NixOS 17.03)
Date: Tue, 14 Mar 2017 12:39:00 +0000
Message-ID: <23729.c286408483@nixpkgs.nixlore.dev>
In-Reply-To: <23729@nixpkgs.nixlore.dev>
References: <23729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23729#issuecomment-286408483
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you say that the two problems I described are linked to each other then?

Those problems could be separate; try to blacklist `mei_wdt` module.

> I'm not really feeling confident enough to do that, and given that the laptop is barely three month old, it shouldn't be needed, should it?

It may be the opposite, ACPIs are often very buggy and fixes come often -- this depends on the vendor and I don't know how good is HP in that field. Anyway let's skip it, can be dangerous after all.

> Actually, I already had problems with backlight buttons (even before I switched to 17.03) that I fixed manually in my configuration. This backlight button problem seems to be the one described here BTW.

It seems to have no connection with ACPI (and that's good :D).
