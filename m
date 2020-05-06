From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative partitioning with systemd-repart/growfs/makefs
Date: Wed, 06 May 2020 11:19:26 +0000
Message-ID: <87073.c624590254@nixpkgs.nixlore.dev>
In-Reply-To: <87073@nixpkgs.nixlore.dev>
References: <87073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87073#issuecomment-624590254
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we already have a lot of manual code doing this in bash in stage2. If https://github.com/NixOS/nixpkgs/issues/72401 is done, we could move all this logic to native implementations.
