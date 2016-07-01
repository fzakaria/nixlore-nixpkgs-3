From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg 3 by default
Date: Fri, 01 Jul 2016 17:01:55 +0000
Message-ID: <16632.c229997788@nixpkgs.nixlore.dev>
In-Reply-To: <16632@nixpkgs.nixlore.dev>
References: <16632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16632#issuecomment-229997788
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Rebuild impact has been tested, as mentioned in the note. What else do you need to confirm?
There are 108 derivations that depend on ffmpeg, those have been built and fixed to ffmpeg_2 where necessary.
The 8 non-building derivations are unrelated errors, the mass failure because of a gnutls breakage on master.
