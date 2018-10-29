From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: clean up
Date: Mon, 29 Oct 2018 05:18:44 +0000
Message-ID: <49254.c433791119@nixpkgs.nixlore.dev>
In-Reply-To: <49254@nixpkgs.nixlore.dev>
References: <49254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49254#issuecomment-433791119
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, libsecret does not install any keyring for you (neither does libgnome-keyring). If remmina fails to work in the absence of a keyring, that is a bug and should be fixed upstream, just like a [similar bug](https://gitlab.gnome.org/GNOME/network-manager-applet/issues/3) in network-manager-applet.
