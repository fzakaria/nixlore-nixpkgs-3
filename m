From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] imagemagick: disable ghostscript vector formats
Date: Wed, 22 Aug 2018 10:30:54 +0000
Message-ID: <45457.c414987566@nixpkgs.nixlore.dev>
In-Reply-To: <45457@nixpkgs.nixlore.dev>
References: <45457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45457#issuecomment-414987566
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I normally sandbox the entire program anyway, because who can trust a PDF viewer to be correct on files not created in a control way. Sandboxing just Ghostscript sounds like a nice plan, but it does seem that, for example, GIMP uses `libgs.so`, not the command-line `gs`.
