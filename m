From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen fails to build on master
Date: Tue, 01 Mar 2016 13:13:31 +0000
Message-ID: <13590.c190719565@nixpkgs.nixlore.dev>
In-Reply-To: <13590@nixpkgs.nixlore.dev>
References: <13590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13590#issuecomment-190719565
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is strange. I do reproduce the build problem, but when I compile the configure test and run it myself, it succeeds (and measures `2` bytes). (Of course I do compile it with the stdenv from 16.03.)
