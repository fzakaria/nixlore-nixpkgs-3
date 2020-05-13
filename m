From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrongly configured org.freedesktop.systemd1 service on user's dbus session with i3
Date: Wed, 13 May 2020 17:15:33 +0000
Message-ID: <87502.c628128917@nixpkgs.nixlore.dev>
In-Reply-To: <87502@nixpkgs.nixlore.dev>
References: <87502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87502#issuecomment-628128917
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it's helpful, but I also get this on SDDM+Plasma5. This on the other hand works:

```
busctl status org.freedesktop.systemd1
```
