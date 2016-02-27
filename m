From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Glibc to 2.23
Date: Sat, 27 Feb 2016 12:24:44 +0000
Message-ID: <13104.c189628073@nixpkgs.nixlore.dev>
In-Reply-To: <13104@nixpkgs.nixlore.dev>
References: <13104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13104#issuecomment-189628073
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all the larger breakages due to glibc 2.22 -> 2.23 should be fixed in master now (libreoffice, webkitgtk, libksysguard). Only a couple individual packages aren't, and I'll leave them broken ATM.
