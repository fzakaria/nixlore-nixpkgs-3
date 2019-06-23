From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.bit32: Tiny patch to fix a LuaJIT-incompatible declaration
Date: Sun, 23 Jun 2019 17:12:07 +0000
Message-ID: <63569.c504770209@nixpkgs.nixlore.dev>
In-Reply-To: <63569@nixpkgs.nixlore.dev>
References: <63569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63569#issuecomment-504770209
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is certainly fine, though that just avoids a warning without any real effect.  Have you tested in some way that the resulting package works well?
