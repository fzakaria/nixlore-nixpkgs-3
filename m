From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.35.0 -> 0.39.0
Date: Fri, 10 Mar 2017 22:02:22 +0000
Message-ID: <23725.c285796942@nixpkgs.nixlore.dev>
In-Reply-To: <23725@nixpkgs.nixlore.dev>
References: <23725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23725#issuecomment-285796942
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran

    nix-env -f . -iA meson

to install meson. Now how do I *uninstall* it?
It doesn't seem to be listed by

    nix-env -q

**EDIT:** It was masquerading as python3.5-meson
