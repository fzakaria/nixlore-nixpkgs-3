From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gelly: broken .desktop icon
Date: Tue, 22 Dec 2026 19:41:48 +0000
Message-ID: <606086.c7965091156@nixpkgs.nixlore.dev>
In-Reply-To: <606086@nixpkgs.nixlore.dev>
References: <606086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606086#issuecomment-7965091156
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icon values are not really supposed to be absolute paths in the general case since it breaks icon themeing. I can check this out later on gnome to see if it's a kde problem or what.
