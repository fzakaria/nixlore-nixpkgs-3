From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc update problem
Date: Thu, 03 Mar 2016 11:51:48 +0000
Message-ID: <13629.c191723497@nixpkgs.nixlore.dev>
In-Reply-To: <13629@nixpkgs.nixlore.dev>
References: <13629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13629#issuecomment-191723497
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I'm afraid the new patchelf is broken in some way. When I cherry-pick 0.8 -> 0.9 to master, it also starts failing with that bus error.
