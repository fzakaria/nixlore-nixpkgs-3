From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.dbus module: more complete docstring
Date: Tue, 21 Jun 2016 20:07:50 +0000
Message-ID: <16405.c227556098@nixpkgs.nixlore.dev>
In-Reply-To: <16405@nixpkgs.nixlore.dev>
References: <16405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16405#issuecomment-227556098
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The servicedir and includedir have different semantics, and I don't think your change reflects that. Could you improve it? See https://dbus.freedesktop.org/doc/dbus-daemon.1.html

Perhaps you could even factor out the directories into a list and use that list both for creating the config and the docstring?
