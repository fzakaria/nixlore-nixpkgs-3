From: "meteficha" <meteficha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hamster-time-tracker doesn't start on current 15.09
Date: Fri, 11 Sep 2015 13:53:53 +0000
Message-ID: <9780.c139553309@nixpkgs.nixlore.dev>
In-Reply-To: <9780@nixpkgs.nixlore.dev>
References: <9780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9780#issuecomment-139553309
X-GitHub-Login: meteficha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding this DBus magic to `services.xserver.desktopManager.gnome3.enable` at the very least?
