From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Glibc to 2.23
Date: Thu, 25 Feb 2016 10:51:56 +0000
Message-ID: <13104.c188724510@nixpkgs.nixlore.dev>
In-Reply-To: <13104@nixpkgs.nixlore.dev>
References: <13104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13104#issuecomment-188724510
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow didn't notice that jobset (or forgot it), but there's no mass breakage. Most of this seems due to webkitgtk, and it looks like it shouldn't be too hard to fix by some patch. I'll look into that.
