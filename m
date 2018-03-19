From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Mon, 19 Mar 2018 17:07:40 +0000
Message-ID: <36927.c374290167@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-374290167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's certainly not wrong, because the working directory is where the repo is located.
I think BorgBackup's regex used to distinguish remote from local might not be perfect (they should recongnize `user@machine:` as remote) and if that's changed we can update the documentation.
Btw, I added a line in the manual that explains how to access sub-repos: `user@machine:repo`.
