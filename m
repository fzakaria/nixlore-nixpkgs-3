From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nixos-rebuild fails to switch system configuration
Date: Sun, 26 Apr 2020 21:04:57 +0000
Message-ID: <86047.c619624714@nixpkgs.nixlore.dev>
In-Reply-To: <86047@nixpkgs.nixlore.dev>
References: <86047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86047#issuecomment-619624714
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might come from https://github.com/NixOS/nixpkgs/commit/ab10bac1b177832b5e6b883ba95bf35f87229267#diff-3a927177ca4e2581b1a7269f33805f74R105. The `if [ -n "$SUDO_USER" ]; then` bit.
