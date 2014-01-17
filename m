From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenJDK cannot be installed because of strange file collision
Date: Fri, 17 Jan 2014 11:39:47 +0000
Message-ID: <1535.c32599135@nixpkgs.nixlore.dev>
In-Reply-To: <1535@nixpkgs.nixlore.dev>
References: <1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1535#issuecomment-32599135
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, as for build inputs, we normally want all to be available, because you need include, lib and possibly others. @edolstra should know details. It hasn't been used much yet, so I suppose we still have to figure out how to do these best (and have the most usual setup as the default).
