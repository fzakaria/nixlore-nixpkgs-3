From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Fri, 19 Feb 2016 11:34:20 +0000
Message-ID: <13119.c186181108@nixpkgs.nixlore.dev>
In-Reply-To: <13119@nixpkgs.nixlore.dev>
References: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-186181108
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai journald specifically reads from kmsg on startup so you can write pre-journald log output there and still have it included in the journal.
