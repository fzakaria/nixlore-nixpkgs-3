From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: make mimeapps desktop specific
Date: Sun, 24 Mar 2019 13:52:32 +0000
Message-ID: <58203.c475961547@nixpkgs.nixlore.dev>
In-Reply-To: <58203@nixpkgs.nixlore.dev>
References: <58203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58203#issuecomment-475961547
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation, the output of
```
xdg-mime query default inode/directory
```
(inside a vm, running sessions terminal)

is always
```
org.gnome.baobab.desktop
```
with or without the change.

So I guess this wasn't working anyways?
