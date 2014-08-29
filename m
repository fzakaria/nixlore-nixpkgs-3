From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] stdenv modularization
Date: Fri, 29 Aug 2014 09:37:01 +0000
Message-ID: <3847.c53855911@nixpkgs.nixlore.dev>
In-Reply-To: <3847@nixpkgs.nixlore.dev>
References: <3847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3847#issuecomment-53855911
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know we can't leave them out. I thought about some include/import equivalent for bash, but that just seemed very cumbersome. We don't really offer any simple way to leave out any parts anyway... we can only add by hooks.
