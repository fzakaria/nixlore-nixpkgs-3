From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xsslock: wait until `pgrep xlock` succeeds
Date: Mon, 21 May 2018 09:07:41 +0000
Message-ID: <40810.c390597632@nixpkgs.nixlore.dev>
In-Reply-To: <40810@nixpkgs.nixlore.dev>
References: <40810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40810#issuecomment-390597632
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86 failure is unrelated. I've seen these several times before. Looks like a sporadic issue on the hydra builder  - the VM doesn't find its primary disk.
