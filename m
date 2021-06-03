From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative partitioning with systemd-repart/growfs/makefs
Date: Thu, 03 Jun 2021 12:28:36 +0000
Message-ID: <87073.c853830656@nixpkgs.nixlore.dev>
In-Reply-To: <87073@nixpkgs.nixlore.dev>
References: <87073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87073#issuecomment-853830656
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it’s fine for new, optional features to only support GPT disks, which have many advantages over MBR anyway and work with both UEFI and legacy BIOS systems.
