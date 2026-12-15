From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 19.5.10 -> 19.6.4
Date: Tue, 15 Dec 2026 12:40:47 +0000
Message-ID: <602647.c7735249111@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647#issuecomment-7735249111
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215124047.tiqNUnpxqtUNLgqg2bgAgcXiPWhPSoxpO2FseeLaScM@z>

Preferably commit the changes in update.py separately, let the update script do the commits for the individual components, and then the fixups in another commit. For now we could maybe also just package the 19.5.x security fix release.
