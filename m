From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claws-mail: installing collides with shared_mime_info
Date: Wed, 30 Sep 2015 16:32:46 +0000
Message-ID: <10156.c144468695@nixpkgs.nixlore.dev>
In-Reply-To: <10156@nixpkgs.nixlore.dev>
References: <10156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10156#issuecomment-144468695
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's probably the easiest work around.

BTW, not respecting the XDG dirs seems a violation of the freedesktop specs for MIME by claws. (And it's why you need the symlink in the first place, as our desktops do put it on XDG paths.)
