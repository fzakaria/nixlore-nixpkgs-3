From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox can't find libnotify.so.4, falls back to XUL popups
Date: Sun, 18 Sep 2016 18:00:16 +0000
Message-ID: <18712.c247862893@nixpkgs.nixlore.dev>
In-Reply-To: <18712@nixpkgs.nixlore.dev>
References: <18712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18712#issuecomment-247862893
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper is a possible place to fix it, but I'm just testing a patch that should fix `firefox-unwrapped` already as I think that's better.
