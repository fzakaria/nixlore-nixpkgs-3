From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmplayer fails to build on Hydra
Date: Fri, 03 Oct 2014 19:49:34 +0000
Message-ID: <4220.c57846885@nixpkgs.nixlore.dev>
In-Reply-To: <4220@nixpkgs.nixlore.dev>
References: <4220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4220#issuecomment-57846885
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't quite wrap my head around why does your fix work; /usr/bin/env is visible from chroot, as seen from error message; it looks like the python is not in PATH, but why would it be so in chroots? Is this expected behaviour?
