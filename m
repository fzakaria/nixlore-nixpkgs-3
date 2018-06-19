From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Tue, 19 Jun 2018 19:52:46 +0000
Message-ID: <42269.c398523960@nixpkgs.nixlore.dev>
In-Reply-To: <42269@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#issuecomment-398523960
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this manually, by restarts with a machine in various stages of (ocassionally non-)degradation. I haven't been able to test degradation of the root device, as I only have a single NVMe root disk, but I see no reason why that should fail.
