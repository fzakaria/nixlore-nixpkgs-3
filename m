From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative partitioning with systemd-repart/growfs/makefs
Date: Sat, 05 Jun 2021 06:44:28 +0000
Message-ID: <87073.c855194185@nixpkgs.nixlore.dev>
In-Reply-To: <87073@nixpkgs.nixlore.dev>
References: <87073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87073#issuecomment-855194185
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I wish you could mark an issue as "never stale")

Or maybe the stale bot should implement some form of exponential backoff?

So when should `systemd-repart` be run? From stage-2 (or initrd even), or when the system is running?
