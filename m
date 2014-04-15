From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a recipe for installing "watch" from procps (#2227)
Date: Tue, 15 Apr 2014 09:16:30 +0000
Message-ID: <2253.c40460924@nixpkgs.nixlore.dev>
In-Reply-To: <2253@nixpkgs.nixlore.dev>
References: <2253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2253#issuecomment-40460924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of procps doesn't make sense on darwin, as there's no `/proc`.

It's ironic to have this expression under `os-specific/linux`, but I agree it does belong to procps :-)
