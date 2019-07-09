From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: add support for wildcards [WIP]
Date: Tue, 09 Jul 2019 04:18:18 +0000
Message-ID: <64238.c509480625@nixpkgs.nixlore.dev>
In-Reply-To: <64238@nixpkgs.nixlore.dev>
References: <64238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64238#issuecomment-509480625
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 2 reasons:

1. We have to worry about whitespaces with a ```for``` loop, and
2. The ```nullglob``` option is a bash thing where as ```find``` is POSIX, so let's use the standard option.
