From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of webkitgtk24
Date: Thu, 09 Feb 2017 14:27:03 +0000
Message-ID: <18312.c278656187@nixpkgs.nixlore.dev>
In-Reply-To: <18312@nixpkgs.nixlore.dev>
References: <18312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18312#issuecomment-278656187
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking `webkitgtk24` itself as broken should be enough.  That won't propagate to `nix-env -qa` normally, but it will throw the message on evaluation.
