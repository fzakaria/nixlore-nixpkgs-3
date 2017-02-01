From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: don't search for units in current-system
Date: Wed, 01 Feb 2017 23:30:52 +0000
Message-ID: <22354.c276817751@nixpkgs.nixlore.dev>
In-Reply-To: <22354@nixpkgs.nixlore.dev>
References: <22354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22354#issuecomment-276817751
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I thought that systemd depends on dbus (don't judge me, I wouldn't be surprised if it depends on gtk :D) but it seems to be false. Still, it affects GTK and Qt at least -- I usually classified this as a mass rebuild.
