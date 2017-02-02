From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweak-tool-3.22 does not start; confused dependencies.
Date: Thu, 02 Feb 2017 12:16:47 +0000
Message-ID: <21851.c276942655@nixpkgs.nixlore.dev>
In-Reply-To: <21851@nixpkgs.nixlore.dev>
References: <21851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21851#issuecomment-276942655
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 it definitely doesn't support Python 3, at least at the moment.

There's a patch on their Bugzilla to port to Python 3: https://bugzilla.gnome.org/show_bug.cgi?id=740219#c7

Unfortunately it's been ignored for about 6 months now.
