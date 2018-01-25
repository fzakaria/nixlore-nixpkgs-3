From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to run with nvidia binary driver on unstable and nixpkgs master
Date: Thu, 25 Jan 2018 22:19:34 +0000
Message-ID: <34271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34271
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I try to run steam I get the following:
````
cray:~$ steam                                                                                                                                                                                                                                                                                                                ~
cp: cannot create regular file '/home/cray/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 18.03.git.42c8d3e 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
/home/cray/.local/share/Steam/steam.sh: line 755: /home/cray/.local/share/Steam/ubuntu12_32/steam: No such file or directory
````

I have deleted ~/.local/share/Steam and ran it again, didn't seem to fix it

EDIT: Should note that steam has worked on this system and config in the recent past, I have all the relevant configuration file options enabled for 32bit libs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34271
