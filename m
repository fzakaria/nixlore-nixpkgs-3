From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Add restartTrigger for sshd_config
Date: Wed, 02 Jan 2019 19:17:12 +0000
Message-ID: <53050.c450956699@nixpkgs.nixlore.dev>
In-Reply-To: <53050@nixpkgs.nixlore.dev>
References: <53050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53050#issuecomment-450956699
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, fixed and only adding the `restartTriggers` now when not socket-activated via systemd.
