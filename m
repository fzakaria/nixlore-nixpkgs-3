From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: after upgrading to XFCE 4.14, themes no longer have effect
Date: Tue, 17 Sep 2019 19:42:09 +0000
Message-ID: <68977.c532371628@nixpkgs.nixlore.dev>
In-Reply-To: <68977@nixpkgs.nixlore.dev>
References: <68977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68977#issuecomment-532371628
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewrk After inspecting the output of `/run/current-system/sw/share/themes/Xfce-dusk/` it's a gtk 2 theme. And most of Xfce is ported to gtk3. So I can probably switch to the Adwaita themes because they're for gtk3.

> How did you get Adwaita and Adwaita-dark themes to show up in the list? All I have are Xfce-$variant themes in the list.

I launched the desktop item for Appearance settings in the default menu.

![Screenshot from 2019-09-17 15 41 13](https://user-images.githubusercontent.com/28888242/65073840-a1bbb800-d961-11e9-9ba2-7dc71c5f5212.png)

It appears to be sorted at the top of the list.
