From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE: main screen stays dark after hibernate
Date: Sun, 29 Apr 2018 18:06:09 +0000
Message-ID: <39648.c385269782@nixpkgs.nixlore.dev>
In-Reply-To: <39648@nixpkgs.nixlore.dev>
References: <39648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39648#issuecomment-385269782
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have experienced a similar problem; the workaround I found iirc is to uncheck "lock screen when system is going to sleep" in the settings of `xfce4-power-manager`. Somehow `loginctl` or something else still locks the screen, but in a non-buggy way.
