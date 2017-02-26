From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: updatedb now uses writable database outside of /nix/store by default
Date: Sun, 26 Feb 2017 08:28:07 +0000
Message-ID: <23152.c282541004@nixpkgs.nixlore.dev>
In-Reply-To: <23152@nixpkgs.nixlore.dev>
References: <23152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23152#issuecomment-282541004
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You checked "tested using sandboxing", but it doesn't seem so.  It should be fixed now.
