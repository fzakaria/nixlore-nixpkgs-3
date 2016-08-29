From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dejavu-fonts: 2.35 -> 2.37, simplify build process
Date: Mon, 29 Aug 2016 18:31:47 +0000
Message-ID: <17523.c243212263@nixpkgs.nixlore.dev>
In-Reply-To: <17523@nixpkgs.nixlore.dev>
References: <17523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17523#issuecomment-243212263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have an idea why we build the font instead of using binary `*.ttf` from upstream directly?

Doing that by default would help me to break a cycle when solving https://github.com/NixOS/nixpkgs/issues/17571.
