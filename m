From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make gpgkey2ssh use absolute path to gpg2, fixes #11912
Date: Mon, 28 Dec 2015 09:28:13 +0000
Message-ID: <11980.c167522852@nixpkgs.nixlore.dev>
In-Reply-To: <11980@nixpkgs.nixlore.dev>
References: <11980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11980#issuecomment-167522852
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A wrapper would work, though to be honest I don't really like the idea of creating a wrapper to make a package compatible with itself. This is not a workaround for NixOS, this is a bug inside the GnuPG source.

Patching 21.nix might be overzealous, I'd be willing to take that one out, depending on what others think.
