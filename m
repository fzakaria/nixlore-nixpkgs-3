From: "thedaemon" <thedaemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on start
Date: Fri, 25 Nov 2022 20:42:56 +0000
Message-ID: <75868.c1327874745@nixpkgs.nixlore.dev>
In-Reply-To: <75868@nixpkgs.nixlore.dev>
References: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-1327874745
X-GitHub-Login: thedaemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I think I created a dupe https://github.com/NixOS/nixpkgs/issues/202907 I have amdgpu Radeon 6750XT. Same issue:

`clay@claydoh:/nix/store/70yxqrmbf3bxjnfn0pbpbfyh9r5y1vkw-blender-3.3.1/bin$ ./blender
Warning: Falling back to the standard locale ("C")
Read prefs: /home/clay/.config/blender/3.3/config/userpref.blend
intern/ghost/intern/GHOST_WindowX11.cpp:191: X11 glXChooseVisual() failed, verify working openGL system!
initial window could not find the GLX extension
Writing: /tmp/blender.crash.txt
Segmentation fault (core dumped)`
