From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost fiber: compile error stray '\357' in program
Date: Mon, 01 Oct 2018 21:20:28 +0000
Message-ID: <47537.c426066967@nixpkgs.nixlore.dev>
In-Reply-To: <47537@nixpkgs.nixlore.dev>
References: <47537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47537#issuecomment-426066967
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tex can you please file an upstream issue about this to get it fixed in the source? Distributed source code shouldn't really contain UTF-8 Byte Order Marks. Since this is only in one file, I think it was accidentally put in by a text editor...
