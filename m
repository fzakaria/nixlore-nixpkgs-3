From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Fri, 14 Nov 2014 10:06:55 +0000
Message-ID: <247.c63036271@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-63036271
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On staging, the default gtk3 theming is changed (probably due upstream changes in 3.12 -> 3.14), which looks better than before by default. However, whenever there's a tree shown, such as in evince index sidebar or liferea, the expand-boxes are invisible. @lethalman: any ideas what's going on? I currently have no other running distro with gtk-3.14 to test against it.
