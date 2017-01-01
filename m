From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv setup: disallow references to the build directory
Date: Sun, 01 Jan 2017 14:18:25 +0000
Message-ID: <21287.c269904639@nixpkgs.nixlore.dev>
In-Reply-To: <21287@nixpkgs.nixlore.dev>
References: <21287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21287#issuecomment-269904639
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be possible, but you typically don't want the binaries depend on source files (i.e. keep them alive).
