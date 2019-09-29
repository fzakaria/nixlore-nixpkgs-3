From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROS packaging
Date: Sun, 29 Sep 2019 22:21:54 +0000
Message-ID: <11713.c536347650@nixpkgs.nixlore.dev>
In-Reply-To: <11713@nixpkgs.nixlore.dev>
References: <11713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11713#issuecomment-536347650
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone! Not sure if anyone is still working on this.

I am working on a self-driving project and would like to get ROS packaged with nix. I am fairly new to nix packaging, so this is quite ambitious. I see many good progress being made in this thread, and am wondering whether I can join the effort and learn from everyone.

I am targeting ros kinetic. So I have been able to build the python dependencies from http://wiki.ros.org/kinetic/Installation/Source

With that, I started to package each single module from ros. I pick catkin as the first one to attack. @akru 's [catkin package](https://github.com/airalab/airapkgs/blob/nixos-unstable/pkgs/development/ros-modules/catkin/default.nix) is a very good start for me (Thanks!), but I was not able to get it working (tried to patch the cmake files, but still cannot fix it).

In short, I am wondering:

1. Is there anyone who is still working on this? If so, can I join the effort to learn instead of fighting alone?
2. Is my strategy correct (to package each ros-module one by one, fighting with cmake)?
3. I am currently working on it in one of my own repos - should it be eventually moved to nixpkgs? I think as a newbie I might be doing many things wrong as there might be some coding/structure style guide for nix.

Thanks a lot!
