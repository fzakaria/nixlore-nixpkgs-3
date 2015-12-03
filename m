From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add coreutils-prefixed to install coreutils as gls, ggrep, etc.
Date: Thu, 03 Dec 2015 19:10:56 +0000
Message-ID: <11421.c161750470@nixpkgs.nixlore.dev>
In-Reply-To: <11421@nixpkgs.nixlore.dev>
References: <11421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11421#issuecomment-161750470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds reasonable. I amended it not to cause a mass rebuild. That was because variables bounded to empty string are passed to the builder, but null bindings aren't.
