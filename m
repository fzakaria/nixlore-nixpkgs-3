From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: 1.0.0-errata1 -> 2.0.0
Date: Sat, 23 May 2020 21:48:21 +0000
Message-ID: <88439.c633144810@nixpkgs.nixlore.dev>
In-Reply-To: <88439@nixpkgs.nixlore.dev>
References: <88439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88439#issuecomment-633144810
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej Thanks

> aa44ca3 should prevent future libaom updates from triggering a mass rebuild.

Nice, that explains it :) I was surprised that this caused so many rebuilds as IIRC mainly ffmpeg-full depends on it, but I forgot to have a closer look.

Edit: Oh and btw would you mind trying to upstream your patch/fix?
