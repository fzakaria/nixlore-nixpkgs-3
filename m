From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_13: 1.13.8 -> 1.13.11, stop setting GOPATH
Date: Sat, 16 May 2020 00:31:48 +0000
Message-ID: <87913.c629560719@nixpkgs.nixlore.dev>
In-Reply-To: <87913@nixpkgs.nixlore.dev>
References: <87913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87913#issuecomment-629560719
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The hook is removed only in staging because it causes lots of rebuilds (which is what staging is for). It will make its way into master eventually.~~

~~EDIT: https://github.com/NixOS/nixpkgs/pull/87758~~

I was mistaken :D
