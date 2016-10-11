From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM shows the nixbld users
Date: Tue, 11 Oct 2016 07:49:32 +0000
Message-ID: <19291.c252838067@nixpkgs.nixlore.dev>
In-Reply-To: <19291@nixpkgs.nixlore.dev>
References: <19291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19291#issuecomment-252838067
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To note: removing `services.xserver.desktopManager.gnome3.enable = true;` solved the issue.
So the problem was coming from a bad interaction between LightDM, Gnome3, and possibly XFCE.
