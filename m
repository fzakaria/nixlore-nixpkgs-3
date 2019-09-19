From: "Ambrevar" <Ambrevar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Thu, 19 Sep 2019 06:54:44 +0000
Message-ID: <68453.c532994465@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-532994465
X-GitHub-Login: Ambrevar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that Next 1.3.2 (to be released this week?) will auto-launch D-Bus.
You can configure the D-Bus path by changing the value of +dbus-launch-command+
in global.lisp.

For the blank window: is glib-networking and gsettings-desktop-schemas
in the user profile?  Those are requirements (propagated inputs) for
WebKitGTK browsers.
