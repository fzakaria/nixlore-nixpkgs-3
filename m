From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE Touchpad configuration UI not compatible with 'services.xserver.libinput.enable' set to 'true'.
Date: Thu, 07 Dec 2017 23:58:15 +0000
Message-ID: <30148.c350131698@nixpkgs.nixlore.dev>
In-Reply-To: <30148@nixpkgs.nixlore.dev>
References: <30148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30148#issuecomment-350131698
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maratbn I'm sorry for missing this. Next time when you want to grab something from master, try:

```
nix-env -f https://codeload.github.com/NixOS/nixpkgs/tar.gz/master -iA xfce.xfce4settings
```
