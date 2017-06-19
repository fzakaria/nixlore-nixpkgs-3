From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux server exits when display-manager.service restarts
Date: Mon, 19 Jun 2017 13:14:21 +0000
Message-ID: <26687.c309435714@nixpkgs.nixlore.dev>
In-Reply-To: <26687@nixpkgs.nixlore.dev>
References: <26687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26687#issuecomment-309435714
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`KillUserProcesses=no` should do it. I will try it later.
EDIT: Did you try running it with `systemd-run --scope --user tmux` ?
