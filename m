From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications not shown by default when using XFCE4
Date: Mon, 19 Dec 2016 08:14:06 +0000
Message-ID: <21266.c267905536@nixpkgs.nixlore.dev>
In-Reply-To: <21266@nixpkgs.nixlore.dev>
References: <21266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21266#issuecomment-267905536
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I thought this used to work.  Xfce just adds stuff to `systemPackages` and expects dbus to find `dbus-1/services` in there.  Maybe we (now) have to use `services.dbus.packages`...
