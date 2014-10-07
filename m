From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation via systemd failed for unit 'dbus-org.freedesktop.hostname1.service'
Date: Tue, 07 Oct 2014 16:10:46 +0000
Message-ID: <4413.c58210301@nixpkgs.nixlore.dev>
In-Reply-To: <4413@nixpkgs.nixlore.dev>
References: <4413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4413#issuecomment-58210301
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not only a warning, whatever you clicked didn't work. It's something hardcoded in gnome. The solution is to fix upstream to fallback to system hostname instead of systemd hostnamed.
