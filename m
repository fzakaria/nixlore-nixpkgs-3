From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash test suite failure after staging merge
Date: Wed, 18 Nov 2015 11:47:20 +0000
Message-ID: <11084.c157687811@nixpkgs.nixlore.dev>
In-Reply-To: <11084@nixpkgs.nixlore.dev>
References: <11084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11084#issuecomment-157687811
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it might've been triggered by some updates in the gtk/glib stack, but the error message isn't very suggestive. https://bugs.freedesktop.org/show_bug.cgi?id=92245
