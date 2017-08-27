From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc-2.26-75
Date: Sun, 27 Aug 2017 21:29:20 +0000
Message-ID: <28622.c325226020@nixpkgs.nixlore.dev>
In-Reply-To: <28622@nixpkgs.nixlore.dev>
References: <28622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28622#issuecomment-325226020
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A single coreutils test started failing :-/
> test-getopt.h:754: assertion 'strcmp (argv[1], "donald") == 0' failed

It seems no use to rush merging this.
