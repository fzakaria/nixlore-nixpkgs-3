From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3: calendar and gtkdialog conflict
Date: Thu, 20 Aug 2015 18:01:54 +0000
Message-ID: <9369.c133099615@nixpkgs.nixlore.dev>
In-Reply-To: <9369@nixpkgs.nixlore.dev>
References: <9369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9369#issuecomment-133099615
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About gnome packages, it's always better to use directly `gnome3.defaultIconTheme` which fixes icons on non-nixos and also propagates `hicolor_icon_theme`.
