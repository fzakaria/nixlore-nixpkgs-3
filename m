From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd on darwin
Date: Fri, 24 Jul 2015 08:07:07 +0000
Message-ID: <8891.c124418026@nixpkgs.nixlore.dev>
In-Reply-To: <8891@nixpkgs.nixlore.dev>
References: <8891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8891#issuecomment-124418026
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they don't build temporarily, then set those pulseaudioSupport and jackSupport to false in your own system. Enabling and disabling flags just because a dependency temporarily fails to build is not a nice solution. We'll often forget about these changes once the two restart building.
