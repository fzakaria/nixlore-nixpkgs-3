From: "bric3" <bric3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't open gnome-tweak-tool on Arch Linux.
Date: Sun, 15 Oct 2017 22:04:53 +0000
Message-ID: <26193.c336745033@nixpkgs.nixlore.dev>
In-Reply-To: <26193@nixpkgs.nixlore.dev>
References: <26193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26193#issuecomment-336745033
X-GitHub-Login: bric3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 3.26.1
```
➜  ~ gnome-tweak-tool -d
DEBUG   : Schema not translated org.gnome.shell (domain: gnome-shell)
DEBUG   : Schema not translated org.gnome.shell (domain: gnome-shell)
DEBUG   : Schema not translated org.gnome.shell (domain: gnome-shell)
DEBUG   : Schema not translated org.gnome.shell (domain: gnome-shell)
DEBUG   : Schema not translated org.gnome.shell (domain: gnome-shell)
DEBUG   : Schema not translated org.gnome.shell (domain: gnome-shell)
DEBUG   : Caching gsettings: <gtweak.gsettings._GSettingsSchema: org.gnome.shell>
DEBUG   : Shell version: [3, 26, 1]
➜  ~ uname -a
Linux hq 4.13.5-1-ARCH #1 SMP PREEMPT Fri Oct 6 09:58:47 CEST 2017 x86_64 GNU/Linux
```
