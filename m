From: "pierrebeaucamp" <pierrebeaucamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] native host connector for gnome extensions: init at 7d99523e90805cb65027cc2f5f1191a957dcf276
Date: Sun, 10 Dec 2017 22:27:12 +0000
Message-ID: <24283.c350586774@nixpkgs.nixlore.dev>
In-Reply-To: <24283@nixpkgs.nixlore.dev>
References: <24283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24283#issuecomment-350586774
X-GitHub-Login: pierrebeaucamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea how to get this to work, even for system wide packages? Snippet from my config:
```
environment.systemPackages = [ 
    pkgs.firefox-devedition-bin
];
services.dbus.packages = [ pkgs.chrome-gnome-shell ];
```
