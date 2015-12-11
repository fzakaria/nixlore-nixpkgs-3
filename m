From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Fri, 11 Dec 2015 09:35:20 +0000
Message-ID: <10351.c163886831@nixpkgs.nixlore.dev>
In-Reply-To: <10351@nixpkgs.nixlore.dev>
References: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-163886831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These can be difficult to debug. You can put `set -x` into some of the later phases to make bash vomit lots of information from that point on. One can usually find in it what command originally throwed the error silently.
