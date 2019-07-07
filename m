From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: add support for wildcards [WIP]
Date: Sun, 07 Jul 2019 17:33:46 +0000
Message-ID: <64238.c509017382@nixpkgs.nixlore.dev>
In-Reply-To: <64238@nixpkgs.nixlore.dev>
References: <64238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64238#issuecomment-509017382
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ln` supports having multiple source files. Really the problem with just using the glob as-is is if it matches none at all.
