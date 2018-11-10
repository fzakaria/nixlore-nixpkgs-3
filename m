From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: do not re-prompt for password
Date: Sat, 10 Nov 2018 01:37:37 +0000
Message-ID: <49896.c437546605@nixpkgs.nixlore.dev>
In-Reply-To: <49896@nixpkgs.nixlore.dev>
References: <49896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49896#issuecomment-437546605
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any difference in behaviour between `switch` and `test`, and if so, why would there be?

Additionally, most mounting-related tasks are applied live with `test` and `switch`, (which is a bit annoying when failing and systemd kicks you to the rescue mode!) Do I misunderstand that this would break the assumption of mounting un-mounted devices during `switch` and `test`?
