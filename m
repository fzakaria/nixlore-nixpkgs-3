From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bump Gnome to 3.18
Date: Thu, 24 Sep 2015 08:14:38 +0000
Message-ID: <10031.c142851120@nixpkgs.nixlore.dev>
In-Reply-To: <10031@nixpkgs.nixlore.dev>
References: <10031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10031#issuecomment-142851120
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I'm already on it. Currently debugging the new gobject-introspection build, it's failing because of custom stupid build commands.

I've already updated all the packages. So here's a list of packages if anybody wants to work on it before I solve the issues:
- [x] gobject-introspection fails to build
- [ ] update gdm, this is really really hard so I don't suggest anyone to do it unless you have plenty of time to waste. I wasn't able to update gdm to 3.16, but maybe 3.18 is easier? Didn't try.
- [ ] gnome-tweak-tool 3.18 needs refreshed patches, sticking with 3.16
- [ ] gtkmm doesn't compile with the new pangomm for some weird c++11 / libsigc++ reason
