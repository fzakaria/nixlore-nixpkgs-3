From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager unable to save OpenVPN settings properly
Date: Sun, 08 Oct 2017 20:50:25 +0000
Message-ID: <30235.c335037509@nixpkgs.nixlore.dev>
In-Reply-To: <30235@nixpkgs.nixlore.dev>
References: <30235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30235#issuecomment-335037509
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `gnome.dconf` installed, it fails with:

```
Oct 08 22:49:06 odyssey.otwiera.cz gnome-keyring-daemon[32063]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Oct 08 22:49:06 odyssey.otwiera.cz .gnome-keyring-[32063]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
```
