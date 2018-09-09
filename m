From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Horizontal lines displayed in Konsole
Date: Sun, 09 Sep 2018 16:56:58 +0000
Message-ID: <32889.c419729278@nixpkgs.nixlore.dev>
In-Reply-To: <32889@nixpkgs.nixlore.dev>
References: <32889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32889#issuecomment-419729278
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the reference, to work around this, set Scale to 1 in System settings > Display and monitor > Displays > Scale display, and set `services.xserver.dpi` or System settings > Fonts > Fonts > Force fonts DPI to your real or desired DPI.

When this DPI is much larger than 100, LibreOffice overscales everything, and the workaround for that is to launch it with DPI set to 96.
