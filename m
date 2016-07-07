From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Thu, 07 Jul 2016 09:56:03 +0000
Message-ID: <3702.c231035023@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-231035023
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bit me today, as I _forgot_ to **MANUALLY** run `sudo loginctl enable-linger m` on a new machine running _declarative_ NixOS… :confused: And my multiplexer was killed.

@layus, nb., one should not link to `master`, as `master` is mutable and your link doesn’t make sense anymore. :smiley_cat:
