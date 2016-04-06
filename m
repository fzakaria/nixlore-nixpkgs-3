From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 16.03 gitlab won't start
Date: Wed, 06 Apr 2016 00:25:43 +0000
Message-ID: <14478.c206045683@nixpkgs.nixlore.dev>
In-Reply-To: <14478@nixpkgs.nixlore.dev>
References: <14478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14478#issuecomment-206045683
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gitlab module sets `GITLAB_LOG_PATH = "${cfg.statePath}/log"`, which gitlab seems to be patched to respect, so something's not right here.
