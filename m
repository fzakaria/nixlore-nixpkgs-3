From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibtool: impure-symlink-style Darwin package
Date: Sat, 25 Aug 2018 23:32:22 +0000
Message-ID: <45634.c416003103@nixpkgs.nixlore.dev>
In-Reply-To: <45634@nixpkgs.nixlore.dev>
References: <45634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45634#issuecomment-416003103
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with @matthewbauer. If the "pure" one works, that'd make me happier than this. The only other idea I have around `ibtool` (which I think we all really want in some form or other) is something like https://github.com/davidquesada/ibtool or hacking at https://github.com/Microsoft/WinObjC, neither of which are super good fits.
