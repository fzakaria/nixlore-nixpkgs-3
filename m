From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openexr fails to build on Mac OS X since e5e31593cebf0322fff2badcb8f85eb2cd40da74
Date: Tue, 28 Apr 2020 17:12:12 +0000
Message-ID: <86134.c620739457@nixpkgs.nixlore.dev>
In-Reply-To: <86134@nixpkgs.nixlore.dev>
References: <86134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86134#issuecomment-620739457
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AcademySoftwareFoundation/openexr/blob/master/INSTALL.md#configuring-via-autoconf seems to indicate that autoconf-based builds are only supported on linux - we may want to switch this to cmake. Building outside of nix via cmake is working fine for me.
