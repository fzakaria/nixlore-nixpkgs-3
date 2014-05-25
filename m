From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/GNOME3: Network and Trash does not work in Files (nautilus)
Date: Sun, 25 May 2014 18:57:17 +0000
Message-ID: <2746.c44142559@nixpkgs.nixlore.dev>
In-Reply-To: <2746@nixpkgs.nixlore.dev>
References: <2746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2746#issuecomment-44142559
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because there's no dbus activation for gvfs services. It should be a service under desktops/gnome3 services.
