From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseeffects requires gnome3-dconf
Date: Fri, 26 Apr 2019 09:07:22 +0000
Message-ID: <54341.c486985687@nixpkgs.nixlore.dev>
In-Reply-To: <54341@nixpkgs.nixlore.dev>
References: <54341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54341#issuecomment-486985687
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `programs.dconf.enable = true` enough? I tried enabling it, but the error does not seem to go away. There's probably more that needs to be done to integrate `pulseeffects` into that whole GNOME/dbus/dconf zoo?
