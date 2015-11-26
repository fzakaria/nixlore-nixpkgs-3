From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde4 kile: editor component missing and crashes
Date: Thu, 26 Nov 2015 13:44:29 +0000
Message-ID: <11277.c159918045@nixpkgs.nixlore.dev>
In-Reply-To: <11277@nixpkgs.nixlore.dev>
References: <11277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11277#issuecomment-159918045
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed the issue a bit further with @vcunat. In this case I was using `kde4.kile` in combination with `services.xserver.desktopManager.kde5.enable = true;`
which is apparently known to cause problems and for now unsupported. Kile does work fine when running kde4.
