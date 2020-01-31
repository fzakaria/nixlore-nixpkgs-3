From: "mraxilus" <mraxilus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical applications do not use Ubuntu's gtk theme correctly
Date: Fri, 31 Jan 2020 23:27:59 +0000
Message-ID: <24006.c580954980@nixpkgs.nixlore.dev>
In-Reply-To: <24006@nixpkgs.nixlore.dev>
References: <24006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24006#issuecomment-580954980
X-GitHub-Login: mraxilus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone found a workaround for this?
I'm trying to launch the `joplin-desktop` package.
I get the follwing output:

```
Gtk-Message: 23:26:34.219: Failed to load module "canberra-gtk-module"
Gtk-Message: 23:26:34.220: Failed to load module "canberra-gtk-module"
Trace/breakpoint trap (core dumped)
```
