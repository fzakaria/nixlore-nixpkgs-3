From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to patch a program which relies on /proc/[pid]/exe?
Date: Mon, 17 Apr 2017 20:51:10 +0000
Message-ID: <24955.c294589298@nixpkgs.nixlore.dev>
In-Reply-To: <24955@nixpkgs.nixlore.dev>
References: <24955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24955#issuecomment-294589298
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the initial xterm should have `XAPPLRESDIR` set by the wrapper, and that should be inherited by the child process.
