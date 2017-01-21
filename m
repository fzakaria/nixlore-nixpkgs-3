From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: Set IPFS_PATH globally when daemon is enabled
Date: Sat, 21 Jan 2017 14:58:12 +0000
Message-ID: <21992.c274266575@nixpkgs.nixlore.dev>
In-Reply-To: <21992@nixpkgs.nixlore.dev>
References: <21992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21992#issuecomment-274266575
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, you can do that. That has the same effect as setting the config file, which also points the command-line tool at that address.

What I'm saying is there's no point in enabling the daemon *without* doing so, and therefore it makes sense to make it the default target for the command. If you'd prefer adding a wrapper script that sets --api, I can do that.
