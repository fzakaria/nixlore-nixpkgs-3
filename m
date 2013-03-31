From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet: doesn't work with i3 as window manager and no desktop manager
Date: Sun, 31 Mar 2013 19:30:11 +0000
Message-ID: <425.c15696576@nixpkgs.nixlore.dev>
In-Reply-To: <425@nixpkgs.nixlore.dev>
References: <425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425#issuecomment-15696576
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. It now only requires to set icon theme (for example gnome-icon-theme) and user to be in `networkmanager` group.
