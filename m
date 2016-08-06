From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa's vdpau is broken
Date: Sat, 06 Aug 2016 19:17:02 +0000
Message-ID: <17559.c238043949@nixpkgs.nixlore.dev>
In-Reply-To: <17559@nixpkgs.nixlore.dev>
References: <17559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17559#issuecomment-238043949
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something fishy going on. Both on 16.03 and master our `${mesa_drivers}` contains lots of broken vdpau-related symlinks. @abbradar: you looked into this recently in #12616, any ideas? Is it "right" that there's only `libvdpau_gallium.so.*` and thus we should just delete the symlinks?
