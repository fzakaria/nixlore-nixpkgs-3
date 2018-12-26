From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] [WIP] X11 updates and refactor
Date: Wed, 26 Dec 2018 20:57:06 +0000
Message-ID: <48549.c450025275@nixpkgs.nixlore.dev>
In-Reply-To: <48549@nixpkgs.nixlore.dev>
References: <48549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48549#issuecomment-450025275
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to rebuild based off of this branch, and most things seem to work, but unfortunately libXp is not building on my desktop. It states that printproto can't be found despite xorgproto being passed in as a buildInput to libXp. Not sure what's going on here, but here's the log in case it helps

https://pastebin.com/D23RxdtT
