From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VNC service with KDE
Date: Sun, 20 Sep 2015 02:55:54 +0000
Message-ID: <9585.c141733538@nixpkgs.nixlore.dev>
In-Reply-To: <9585@nixpkgs.nixlore.dev>
References: <9585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9585#issuecomment-141733538
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS could do with a tigervnc service. It is on my todo list. Porting it from Fedora _should_ be trivial.
tigervnc installs the required vnc module for the xserver already. It should be as simple as install tiger vnc, open the correct ports on the firewall, vncpasswd, start the systemd unit and vnc into the machine.
I will probably be referring to https://wiki.archlinux.org/index.php/TigerVNC when I find time to have a bash at this as it is very helpful.
