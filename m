From: "sharuzzaman" <sharuzzaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot start libreoffice after installation
Date: Tue, 10 Sep 2019 07:31:41 +0000
Message-ID: <67933.c529810708@nixpkgs.nixlore.dev>
In-Reply-To: <67933@nixpkgs.nixlore.dev>
References: <67933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67933#issuecomment-529810708
X-GitHub-Login: sharuzzaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I upgraded nix and then performing the install again.

Then I rename fonts.conf to fonts.conf.old

[root@sahmatra fonts]# pwd
/etc/fonts
[root@sahmatra fonts]# ls -l
total 12
drwxr-xr-x. 2 root root 4096 Jul 29 22:14 conf.d
-rw-r--r--. 1 root root 2643 Nov 30  2018 fonts.conf.old

Launching libreoffice from folder
[sahmatra@sahmatra bin]$ pwd
/home/sahmatra/.nix-profile/bin

got the following error:

[sahmatra@sahmatra bin]$ ./libreoffice 
javaldx failed!
Warning: failed to read path from javaldx

(soffice:24235): Gtk-WARNING **: 15:26:31.142: Locale not supported by C library.
	Using the fallback 'C' locale.
Gtk-Message: 15:26:31.177: Failed to load module "pk-gtk-module"
Gtk-Message: 15:26:31.177: Failed to load module "canberra-gtk-module"
Gtk-Message: 15:26:31.178: Failed to load module "pk-gtk-module"
Gtk-Message: 15:26:31.178: Failed to load module "canberra-gtk-module"
Fontconfig error: Cannot load default config file
LibreOffice 6.3 - Fatal Error: The application cannot be started. 
User installation could not be completed. 

Screenshot:

![Screenshot from 2019-09-10 15-26-40](https://user-images.githubusercontent.com/7421941/64593112-0ca84480-d3e0-11e9-9f4b-c0ce6b4e93d3.png)
