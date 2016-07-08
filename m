From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 2.0.3 -> 2.1.0
Date: Fri, 08 Jul 2016 10:48:37 +0000
Message-ID: <16773.c231331106@nixpkgs.nixlore.dev>
In-Reply-To: <16773@nixpkgs.nixlore.dev>
References: <16773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16773#issuecomment-231331106
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, strace is not so good for complicated apps like that. What about gdb, if you can run `gdb slack` and then get the backtrace (`bt`) it might help.
