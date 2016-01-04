From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg package set does not allow proper overriding of its elements
Date: Mon, 04 Jan 2016 14:33:11 +0000
Message-ID: <11944.c168692425@nixpkgs.nixlore.dev>
In-Reply-To: <11944@nixpkgs.nixlore.dev>
References: <11944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11944#issuecomment-168692425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I assume it is possible to override it, only the code to do so would be rather complex/clumsy. It's a problem shared by all nested attribute sets. We really should improve this somehow.

/cc @nbp (who's done lots of related stuff, I believe).
