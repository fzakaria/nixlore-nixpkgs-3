From: "meteficha" <meteficha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hamster-time-tracker doesn't start on current 15.09
Date: Fri, 11 Sep 2015 11:30:06 +0000
Message-ID: <9780.c139520109@nixpkgs.nixlore.dev>
In-Reply-To: <9780@nixpkgs.nixlore.dev>
References: <9780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9780#issuecomment-139520109
X-GitHub-Login: meteficha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using GNOME 3 as well :).  Adding `services.dbus.packages = [ pkgs.gnome3.gconf ];` made it work ([and its extension too!](https://extensions.gnome.org/extension/425/project-hamster-extension/)). 

Whose fault is it then? Hamster, dbus, gconf, GNOME?
