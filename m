From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5.dolphin: QPixmap problem
Date: Sun, 06 Mar 2016 14:33:01 +0000
Message-ID: <11556.c192897958@nixpkgs.nixlore.dev>
In-Reply-To: <11556@nixpkgs.nixlore.dev>
References: <11556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11556#issuecomment-192897958
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<strike>I found a solution:</strike> `export XDG_CURRENT_DESKTOP=kde && dolphin` solves this issue as long as KDE is enabled as desktop manager.
So where can I add this variable globally? And how to solve this issue without KDE as DM?
