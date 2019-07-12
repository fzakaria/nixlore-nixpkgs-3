From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM GTK greeter doesn't switch to greeter VT
Date: Fri, 12 Jul 2019 23:38:58 +0000
Message-ID: <60651.c511064084@nixpkgs.nixlore.dev>
In-Reply-To: <60651@nixpkgs.nixlore.dev>
References: <60651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60651#issuecomment-511064084
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopeful bugreport against the i915 component
* https://bugs.freedesktop.org/show_bug.cgi?id=110863

It's speculated that's is a poor interaction related to `lightdm-gtk-greeter` specifically, so another possible workaround would be to not use it.

Edit: it does appear that only `slick-greeter` doesn't have this issue...
