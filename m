From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative partitioning with systemd-repart/growfs/makefs
Date: Wed, 03 Jun 2020 18:15:16 +0000
Message-ID: <87073.c638372812@nixpkgs.nixlore.dev>
In-Reply-To: <87073@nixpkgs.nixlore.dev>
References: <87073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87073#issuecomment-638372812
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it again, we might even be able to do this before we have systemd-in-initrd - depends on when mountpoints made with`autoFormat` need to be available.

Related: https://github.com/NixOS/nixpkgs/issues/41180
