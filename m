From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Mon, 23 Nov 2015 13:59:29 +0000
Message-ID: <11177.c158939144@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158939144
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I gather that the Nix manual section that talks about channels is then out of date.

There seems nothing wrong about [the manual section](http://nixos.org/nix/manual/#sec-channels). It's mentioned (in a few words) that channels contain a manifest, and they still do, I think, only it's not really relevant for nowadays usage.

> Is there any way to contribute documentation without using DocBook?

I think @domenkozar wrote some parts in some markdown-like format, but most is in DocBook (which is a format quite often used for technical docs). There are various convertors, so you might well write in anything else and then jut export.

> That is to say, the Fossil is really great and might be a solution for the Nix documentation project.

Switching from git to fossil seems extremely unlikely in near future. There would have to be much clearer advantages to go with another switch. And I remember fossil _was_ considered when we were switching svn -> git(hub).
