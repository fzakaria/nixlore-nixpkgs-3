From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK2 / XFCE 4.14 Adwaita and Adwaita-dark theme has colors mixed up
Date: Thu, 10 Oct 2019 18:36:28 +0000
Message-ID: <70922.c540716809@nixpkgs.nixlore.dev>
In-Reply-To: <70922@nixpkgs.nixlore.dev>
References: <70922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70922#issuecomment-540716809
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same behavior as you with thunar. I tried deleting `.config/hexchat/colors.conf` and restarting hexchat, and now it has black text that turns white when selecting, but the black text is difficult to see because of the incorrect blue color.

![Screenshot_2019-10-10_14-34-48](https://user-images.githubusercontent.com/106511/66596575-25d11c00-eb6b-11e9-98e1-3b81b718db1b.png)

Here I have selected the second half of the input box. The problem goes away when the box is not focused.

Did you try the CPU Graph plugin?
