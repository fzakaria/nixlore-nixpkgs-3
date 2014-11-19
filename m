From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Wed, 19 Nov 2014 17:40:26 +0000
Message-ID: <5051.c63680709@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-63680709
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe vboxvideo DRI has been been in `/run/opengl-driver/lib/dri`? I get this from journalctl: 

```
nixos gnome-session[1899]: libGL error: dlopen /run/opengl-driver/lib/dri/vboxvideo_dri.so failed (/run/opengl-driver/lib/dri/vboxvideo_dri.so: cannot open shared object file: No such file or directory)
```
