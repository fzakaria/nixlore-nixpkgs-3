From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Wed, 03 Dec 2014 09:45:56 +0000
Message-ID: <5200.c65380460@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-65380460
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see that we do _not_ source `~/.profile` when starting an X session. We source `/etc/profile` and `~/.xprofile`. I actually assumed that `~/.profile` is supposed to always be sourced... does anyone know if there's some kind of UNIX or whatever documentation for these? Such things always seem so ad-hoc and confusing to me.
