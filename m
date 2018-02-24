From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita segfaults during save when using xmonad (using plasma5 is fine) (17.09 regression)
Date: Sat, 24 Feb 2018 15:14:54 +0000
Message-ID: <30807.c368235048@nixpkgs.nixlore.dev>
In-Reply-To: <30807@nixpkgs.nixlore.dev>
References: <30807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30807#issuecomment-368235048
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same error messages with another Qt application I'm trying to package. For me putting `kxmlgui` in `environment.systemPackages` solved the problem while adding it to the package's dependencies didn't help.
