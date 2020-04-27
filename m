From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson no longer able to pick up Boost
Date: Mon, 27 Apr 2020 20:53:10 +0000
Message-ID: <86131.c620228094@nixpkgs.nixlore.dev>
In-Reply-To: <86131@nixpkgs.nixlore.dev>
References: <86131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-620228094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, it seems to work without the variables when the project does not check for specific modules:

* https://github.com/MusicPlayerDaemon/MPD/blob/3c955639a7e5d4bd5fb13b62e12407ea97099e86/meson.build#L193
* https://github.com/MusicPlayerDaemon/ncmpc/blob/c21af66fa636ac61642c2b434a467aa1ec0ca9be/meson.build#L167
