From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add ding the dictionary lookup
Date: Tue, 29 Dec 2015 12:25:23 +0000
Message-ID: <11989.c167779775@nixpkgs.nixlore.dev>
In-Reply-To: <11989@nixpkgs.nixlore.dev>
References: <11989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11989#issuecomment-167779775
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think that its unfortunate that we declare the dependencies in one line.
> That makes addition/removal of dependencies really hard to read in diffs.

That depends on the SW showing the diffs. Those I use highlight what's changed on similar lines (and so does github). Having one attribute per line tends to blow the total number of lines, so expressions that could be inspected on one screenful don't fit anymore. It might be just my personal preference...
