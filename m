From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pulseaudio support for 32bit alsa app playback on 64bit linux.
Date: Mon, 29 Sep 2014 01:57:00 +0000
Message-ID: <4057.c57109451@nixpkgs.nixlore.dev>
In-Reply-To: <4057@nixpkgs.nixlore.dev>
References: <4057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4057#issuecomment-57109451
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar 
That was one of the hopes for this patch. However of the few steam games I have which didn't have sound working prior to this patch (ie. ftl, prison architect), none of them were helped by this patch (and you currently need to manually link the /etc/asound.conf file to /host-etc/asound.conf), I suspect incompatibilities with their specific sdl versions, but I haven't had a chance to investigate deeper.

@aristidb 
No worries, it forces rebuild of quite a few big desktop applications,
