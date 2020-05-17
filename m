From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Connect non-functional on Sway
Date: Sun, 17 May 2020 10:03:03 +0000
Message-ID: <87785.c629772723@nixpkgs.nixlore.dev>
In-Reply-To: <87785@nixpkgs.nixlore.dev>
References: <87785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87785#issuecomment-629772723
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have firewall enabled? Try
 https://userbase.kde.org/KDEConnect#I_have_two_devices_running_KDE_Connect_on_the_same_network.2C_but_they_can.27t_see_each_other

Usually upstream is better at debugging this. Although NixOS is a weird beast, it's not that different in certain senses compared to other distros. If you'll open a thread at their community forums, I'll be happy to help you if they ask you "what is the output of this command?" or "what are the contents of your "/etc/file" and you don't have that command or that file available. Commenting to such questions by other distros' users will need just a bit of adaptation from you, as a NixOS user but it's not impossible.

Feel free to ping me here if you need help. Also, tell them you use NixOS and don't worry that they won't help you because of that.
