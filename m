From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Sat, 28 Mar 2020 01:53:42 +0000
Message-ID: <77884.c605377799@nixpkgs.nixlore.dev>
In-Reply-To: <77884@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#issuecomment-605377799
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify what I just wrote, you can ignore that error about pystray. If you ignore it, plex-mpv-shim still works as expected. If I patch plex-mpv-shim to see pystray, it just hits an error about tkinter and gives up on the GUI again.
