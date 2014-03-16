From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration.pl: Interact via DBus
Date: Sun, 16 Mar 2014 10:57:24 +0000
Message-ID: <1665.c37754146@nixpkgs.nixlore.dev>
In-Reply-To: <1665@nixpkgs.nixlore.dev>
References: <1665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1665#issuecomment-37754146
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good idea to me (but haven't tested yet). The only downside would be that switch-to-configuration will fail if dbus is down. But I guess that won't be a problem anymore in the glorious kdbus future.
