From: "yungcheeze" <yungcheeze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: workrave: cannot change settings
Date: Thu, 30 Jul 2020 14:46:20 +0000
Message-ID: <56077.c666416779@nixpkgs.nixlore.dev>
In-Reply-To: <56077@nixpkgs.nixlore.dev>
References: <56077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56077#issuecomment-666416779
X-GitHub-Login: yungcheeze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me

```
services.dbus.packages = [ pkgs.gnome3.dconf ];
```

https://github.com/NixOS/nixpkgs/issues/24333#issuecomment-289235108
