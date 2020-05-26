From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 11:28:50 +0000
Message-ID: <88767.c633967758@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-633967758
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems phosh controls squeekboard visibility via dbus: https://source.puri.sm/Librem5/phosh/-/blob/master/src/osk-manager.c#L17. The .desktop file should be unrelated.
> 
> One should be able to show/hide the keyboard with the following commands:
> 
> $ busctl call --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 SetVisible b true
> $ busctl call --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 SetVisible b fals

@flokli I'm not sure but I think the desktop file is used to register/activate the domain with an application https://developer.gnome.org/desktop-entry-spec/ so dbus neens to find the desktop file. 
but I don't know..
