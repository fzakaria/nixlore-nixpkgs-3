From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transient test failures
Date: Tue, 26 Apr 2016 16:06:44 +0000
Message-ID: <14733.c214795754@nixpkgs.nixlore.dev>
In-Reply-To: <14733@nixpkgs.nixlore.dev>
References: <14733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14733#issuecomment-214795754
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

possibly related, http://i.imgur.com/zd1fpWG.png

i was trying to debug some xorg stuff, and discovered xorg cant load libdbus, because libz files are in the dbus derivation!

12 hours later, the exact same qemu-vm did the right thing, and dbus was inside the dbus derivation, it fixed itself
