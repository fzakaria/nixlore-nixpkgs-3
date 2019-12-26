From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-flashback: add option to replace gnome-screensaver with xscreensaver
Date: Thu, 26 Dec 2019 16:00:19 +0000
Message-ID: <76540.c569080897@nixpkgs.nixlore.dev>
In-Reply-To: <76540@nixpkgs.nixlore.dev>
References: <76540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76540#issuecomment-569080897
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd really appreciate some help with how to structure this. Also, currently it works because gnome launches the dbus service for `gnome-screensaver`, but really it should be autostarted by gnome-flashback. I couldn't get this to work though.
