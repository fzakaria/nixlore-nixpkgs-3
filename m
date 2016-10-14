From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Fri, 14 Oct 2016 15:32:34 +0000
Message-ID: <19081.c253835565@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-253835565
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I didn't test with 1.8 but i'm quite confident it works.
The separate expression could use override to share the common stuff.
I think that the patched version should not live inside of `pkgs/desktops/gnome` since it's not part of the gnome release..

@vcunat do you have an opinion on the xserver module?
