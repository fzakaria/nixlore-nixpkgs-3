From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Systemd Upgrade Patches
Date: Wed, 09 Apr 2014 23:01:44 +0000
Message-ID: <1985.c40026934@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985#issuecomment-40026934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant: IMO we don't need to change stdenv's linuxHeaders, and instead just pass newer ones to systemd (for the time being). It compiles fine; I'll test (probably) tomorrow. https://github.com/vcunat/nixpkgs/commits/p/systemd
