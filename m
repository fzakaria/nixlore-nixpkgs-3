From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm updates
Date: Sun, 28 Jul 2013 20:45:38 +0000
Message-ID: <574.c21690676@nixpkgs.nixlore.dev>
In-Reply-To: <574@nixpkgs.nixlore.dev>
References: <574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574#issuecomment-21690676
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, my restarts seem to be for different reasons, as I don't change available/default sessions, only greeter versions.

Now it seems fine. With gtk3 the icons work as before, so I made it the default, as it seems better supported anyway. I don't know where it takes the icons from, otherwise I would add them via an XDG wrapper (it isn't in the standard hicolor_icon_theme).

I think this can be merged. It certainly isn't perfect, but probably it's an improvement/update.
