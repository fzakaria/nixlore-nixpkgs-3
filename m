From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Useless warnings like File format not recognized
Date: Sat, 04 Apr 2015 19:49:44 +0000
Message-ID: <7166.c89650117@nixpkgs.nixlore.dev>
In-Reply-To: <7166@nixpkgs.nixlore.dev>
References: <7166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7166#issuecomment-89650117
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is that it's not so easy to find (in a shell) whether a file is strippable or not. Our stdenv tries it on any executable. (BTW, I do recommend the `-Q` option regardless of fixing this.)
