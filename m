From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seafile-client: fails to launch due to `Could not find the Qt platform plugin "xcb"` in 20.03
Date: Mon, 24 Feb 2020 21:14:26 +0000
Message-ID: <80976.c590551574@nixpkgs.nixlore.dev>
In-Reply-To: <80976@nixpkgs.nixlore.dev>
References: <80976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80976#issuecomment-590551574
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was large issue that a lot of qt apps in nixpkgs weren't packaged correctly https://github.com/NixOS/nixpkgs/issues/65399. Hopefully people will read the qt section of the manual now, since it's always been to do https://github.com/worldofpeace/nixpkgs/commit/43bb5bffda01e7a6e7c18d24f755b729b43b957a
