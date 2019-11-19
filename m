From: "jamescostian" <jamescostian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: skypeforlinux: prevent constant breakage using web.archive.org
Date: Tue, 19 Nov 2019 16:19:36 +0000
Message-ID: <73597.c555583536@nixpkgs.nixlore.dev>
In-Reply-To: <73597@nixpkgs.nixlore.dev>
References: <73597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73597#issuecomment-555583536
X-GitHub-Login: jamescostian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but unfortunately, that band-aid will eventually fall off, and then someone will try to install skype and have a bad experience with installing via Nix. [This comment](https://github.com/NixOS/nixpkgs/issues/32977#issuecomment-353692842) on yet another issue in this repo about skype breaking highlights the issue well, and links to several other times stuff like this has happened.

That's why I suggest using a link that won't break, e.g. http://web.archive.org/web/20191118025647/https:/repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_8.51.0.92_amd64.deb
