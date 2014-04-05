From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvfs/gio modules, e.g. in Xfce + LibreOffice
Date: Sat, 05 Apr 2014 18:20:33 +0000
Message-ID: <1357.c39646426@nixpkgs.nixlore.dev>
In-Reply-To: <1357@nixpkgs.nixlore.dev>
References: <1357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1357#issuecomment-39646426
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we still use global plugin dirs. For example, gst plugins haven't created any crash for me yet, but IMO the problems may be similar for any kind of plugins (e.g. built against different libc or base plugin lib).
