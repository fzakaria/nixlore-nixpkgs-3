From: "rydnr" <rydnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo broken on 17.03
Date: Sun, 02 Apr 2017 20:50:29 +0000
Message-ID: <24541.c291014129@nixpkgs.nixlore.dev>
In-Reply-To: <24541@nixpkgs.nixlore.dev>
References: <24541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24541#issuecomment-291014129
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, and filled-in an issue [1] in Pharo issue tracker. However, it's difficult to set up an environment to reproduce it, since it requires a NixOS installation.
My plan is to prepare such an environment and help fixing the issue.
Meanwhile, I launch pharo in a Docker environment, and sharing the X windows from the host.

[1] https://pharo.fogbugz.com/f/cases/19729#BugEvent.184319
