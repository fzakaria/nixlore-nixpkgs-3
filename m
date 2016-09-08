From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Thu, 08 Sep 2016 13:28:13 +0000
Message-ID: <16514.c245596837@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-245596837
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds unlikely. On an FHS system, the following 3 files would be exactly the same format:
- /usr/share/dbus-1/system.conf
- /etc/dbus-1/system.conf
- /etc/dbus-1/system-local.conf
