From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 11 Oct 2019 22:06:45 +0000
Message-ID: <70357.c541240140@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541240140
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing looks out of the ordinary, gnome-initial-setup stuff appears to be correct
```
Oct 11 23:32:29 kaiser gdm[1148]: GdmDisplay: Failed to read kernel commandline: Could not match gnome.initial-setup= in kernel cmdline
Oct 11 23:32:29 kaiser gdm[1148]: doing initial setup? no
```

https://github.com/GNOME/gdm/blob/7d63bd5f7ae81ae3d316623cf0f284e9e49ed55d/daemon/gdm-display.c#L1558
