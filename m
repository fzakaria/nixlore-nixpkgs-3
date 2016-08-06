From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transparent VM-based cross-platform evaluation of nixpkgs
Date: Sat, 06 Aug 2016 21:20:50 +0000
Message-ID: <12039.c238049323@nixpkgs.nixlore.dev>
In-Reply-To: <12039@nixpkgs.nixlore.dev>
References: <12039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12039#issuecomment-238049323
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standard cross-compilation works, but many packages need tweaks for particular platform combinations. For a couple of months I worked on linux -> mingw cross for some packages, and I think I saw some changes for linux -> darwin as well, but it might've rotten a bit...
