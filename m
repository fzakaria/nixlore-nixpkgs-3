From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to mount a USB-connected Android device
Date: Sun, 14 Jan 2018 13:23:15 +0000
Message-ID: <23186.c357511623@nixpkgs.nixlore.dev>
In-Reply-To: <23186@nixpkgs.nixlore.dev>
References: <23186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23186#issuecomment-357511623
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin it does not work for me automatically. I have xfce4 installed. android devices (maybe all mtp devices) don't show up in thunar on the left(until i mount it). i can mount it with jmtpfs, but have problems with that.(unreliable with big files, hangs). 
I do not have gvfs-mtp and don't know where to get that command from. maybe that is the issue for xfce/thunar. `gvfs-mount -li` does not list my phone, but `jmtpfs -l` does.

any hints to get thunar to list unmounted mtp devices?

i installed gnome3 additional to xfce and now thunar sees the phone even if it is not mounted. but it directly disconnects directly after mounting (or after a few seconds), when i try to mount through thunar...
