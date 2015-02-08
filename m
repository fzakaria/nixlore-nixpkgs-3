From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce on environment.etc.*.source does not have "forcing" effect
Date: Sun, 08 Feb 2015 21:11:16 +0000
Message-ID: <6161.c73432074@nixpkgs.nixlore.dev>
In-Reply-To: <6161@nixpkgs.nixlore.dev>
References: <6161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6161#issuecomment-73432074
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am adding tests cases, and so far I was not able to reproduce this issue on top of master.
Can you mention which version of nixos you are based on, and possibly other parts of your configurations such that I can reproduce.

I tried redefining inputrc, and failed to reproduce the above issue on 15.05.
Are you sure this error message was related to this option definition?
