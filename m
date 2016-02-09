From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver.displayManager: lightdm as default
Date: Tue, 09 Feb 2016 19:49:52 +0000
Message-ID: <12690.c182030693@nixpkgs.nixlore.dev>
In-Reply-To: <12690@nixpkgs.nixlore.dev>
References: <12690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12690#issuecomment-182030693
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen KDE based distros use SDDM. If i'm not mistaken GNOME distros use lightdm? If KDE already is used for the graphical live cd I think SDDM will be a good choice.

But is it possible to check if the user enaled a particular desktop env and then if displayManager is not set, then choose lightdm if desktop env is GNOME etc.
