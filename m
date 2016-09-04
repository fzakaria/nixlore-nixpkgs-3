From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Start session D-Bus daemon via systemd user units
Date: Sun, 04 Sep 2016 18:32:55 +0000
Message-ID: <18222.c244620827@nixpkgs.nixlore.dev>
In-Reply-To: <18222@nixpkgs.nixlore.dev>
References: <18222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18222#issuecomment-244620827
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg my point is about disabling dbus user if there's no X at all, not if certain users have it or not. If X doesn't start, then dbus user doesn't start by default. If there's X, then dbus starts by default.

Why do you want this much to use upstream systemd units? In NixOS we often write our own units, it's just fine. Systemd units are so easy it's not a problem to maintain them.
