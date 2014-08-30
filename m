From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add oxygen-gtk3.
Date: Sat, 30 Aug 2014 11:54:07 +0000
Message-ID: <3829.c53956317@nixpkgs.nixlore.dev>
In-Reply-To: <3829@nixpkgs.nixlore.dev>
References: <3829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3829#issuecomment-53956317
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine, but I'm having trouble testing it. I added a file: 

/home/goibhniu/.config/gtk-3.0/settings.ini 

```
[Settings]
gtk-theme-name = oxygen-gtk
```

and tried to test the theme with:

```
XDG_CONFIG_HOME=/home/goibhniu/.config GTK_DATA_PREFIX=/nix/store/v5ix33n1snfb97cl4vi3pkrrw9sk40zy-oxygen-gtk3-1.4.0/share/themes result/bin/oxygen-gtk3-demo
```

I also tried another program which uses gtk3, gtkpod. Both appear unstyled. Any pointers?
