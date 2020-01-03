From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frescobaldi fails to start
Date: Fri, 03 Jan 2020 10:02:07 +0000
Message-ID: <76847.c570525259@nixpkgs.nixlore.dev>
In-Reply-To: <76847@nixpkgs.nixlore.dev>
References: <76847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76847#issuecomment-570525259
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce on Sway (Wayland):

```
$ nix run nixpkgs.frescobaldi
[18 copied (130.4 MiB), 27.5 MiB DL]
$ frescobaldi
Using Wayland-EGL
Using the 'xdg-shell' shell integration
# executable runs fine
```
