From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv setup: disallow references to the build directory
Date: Sun, 01 Jan 2017 16:40:57 +0000
Message-ID: <21287.c269909806@nixpkgs.nixlore.dev>
In-Reply-To: <21287@nixpkgs.nixlore.dev>
References: <21287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21287#issuecomment-269909806
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general contention about weak references is that they break purity (slightly).  Note that there are ways to use weak references already, via obfuscating them, e.g. https://github.com/NixOS/nixpkgs/pull/15539.
