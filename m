From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloog: patch to use ppl version 1.0
Date: Sun, 13 Apr 2014 12:36:17 +0000
Message-ID: <2236.c40306606@nixpkgs.nixlore.dev>
In-Reply-To: <2236@nixpkgs.nixlore.dev>
References: <2236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2236#issuecomment-40306606
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that simply adding autoreconfHook didn't work.

BTW, I can't see anything in nixpkgs that actually uses cloogppl -- there are packages derived from gcc44 and gcc45, but all set it as null. Is it really unused?
