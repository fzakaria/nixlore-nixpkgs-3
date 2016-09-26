From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop suspends again incorrectly after opening the lid
Date: Mon, 26 Sep 2016 19:07:58 +0000
Message-ID: <18981.c249666676@nixpkgs.nixlore.dev>
In-Reply-To: <18981@nixpkgs.nixlore.dev>
References: <18981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18981#issuecomment-249666676
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I suppose it could be related to that issue. I am not able to suspend my laptop with the power button but what is more interesting is that your configuration suggestion now made it work properly.

@groxxda No, I have not explicitly installed acpid, but I found out that I have a process ktpacpid running. Is it good or bad? :) I am running KDE at the moment by the way.

Do you think there is a conflict between ktpacpid and systemd?

Thanks for the tip about udevadm monitor, I might look into it, I have some other issues that I need to resolve where it can be useful. :)
