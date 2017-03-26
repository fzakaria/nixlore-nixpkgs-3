From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text tries to use /bin/bash when executing commands for build systems
Date: Sun, 26 Mar 2017 19:25:47 +0000
Message-ID: <12011.c289308195@nixpkgs.nixlore.dev>
In-Reply-To: <12011@nixpkgs.nixlore.dev>
References: <12011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12011#issuecomment-289308195
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, @globin: This change was cherry-picked to 17.03 but not 16.09; it looks to me like it would not have any conflicts.

As it is a bug, it should probably be cherry-picked to 16.09, followed by closing this issue.
