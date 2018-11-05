From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Mon, 05 Nov 2018 18:08:32 +0000
Message-ID: <48637.c435975344@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-435975344
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is `services.xserver.desktopManager.elementary.enable` not called `services.xserver.desktopManager.pantheon.enable`?

gnome3, plasma5, xfce etc are also only the desktop names, not the name of an operating system or organisation.

Not sure if that is what they want. See Name at https://elementary.io/brand
I just asked them: https://twitter.com/davidak/status/1059507160156123136
