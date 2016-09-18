From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox can't find libnotify.so.4, falls back to XUL popups
Date: Sun, 18 Sep 2016 20:31:15 +0000
Message-ID: <18712.c247875048@nixpkgs.nixlore.dev>
In-Reply-To: <18712@nixpkgs.nixlore.dev>
References: <18712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18712#issuecomment-247875048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works, but I'll re-test with ESR and thunderbird notifications before pushing.

As for the patch, I don't feel like reviewing such nontrivial stuff, leaving that to upstream 8-)
