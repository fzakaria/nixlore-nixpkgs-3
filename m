From: "fghibellini" <fghibellini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang on OSX doesn't output DWARF symbols like the one shipped with OSX
Date: Sat, 15 Dec 2018 06:30:44 +0000
Message-ID: <52148.c447542015@nixpkgs.nixlore.dev>
In-Reply-To: <52148@nixpkgs.nixlore.dev>
References: <52148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52148#issuecomment-447542015
X-GitHub-Login: fghibellini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick answer!

Based on https://stackoverflow.com/a/32299029 I would think dsymutil is supposed to be Apple specific.

Does the llvm release of dsymutil mean this (separate debug info linking) will become standard across operating systems or the llvm dsymutil is also supposed to be used only on OSX?
