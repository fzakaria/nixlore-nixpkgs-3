From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modified `findInputs` breaks backward compatibility
Date: Sun, 27 Aug 2017 20:27:51 +0000
Message-ID: <28600.c325222650@nixpkgs.nixlore.dev>
In-Reply-To: <28600@nixpkgs.nixlore.dev>
References: <28600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28600#issuecomment-325222650
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just because it's a small function documented in the public facing manual doesn't mean one can hand wave it away as being internal and therefore may be broken at will.

It's a function inside stdenv that is **not** documented in the manuals, and it clearly feels an internal function to me.  (Well, point me to the point where it is documented, but I did search really hard.)

BTW, if you want nixpkgs with minimal changes, we have the stable branch exactly for that purpose.
