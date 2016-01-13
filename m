From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Wed, 13 Jan 2016 12:58:09 +0000
Message-ID: <12132.c171282828@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171282828
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the first patch posted by @abbradar I get a whitescreen. After applying the patch I can see the greeter and all looks normal but I type my password into the input box for my user account and press enter and nothing happens.
I found QIODevice::write(QLocalSocket): device not open in journalctl. So I now have a new issue which is preventing me from logging in. But so far I can actually see the greeter; which is a huge improvement.
