From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Sat, 16 Jun 2018 07:50:01 +0000
Message-ID: <42087.c397795102@nixpkgs.nixlore.dev>
In-Reply-To: <42087@nixpkgs.nixlore.dev>
References: <42087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42087#issuecomment-397795102
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish we could leverage modern approaches such as udev instead of these hacky shell scripts...
But it seems zfsonlinux still has no implementation for that.
cc @woffs for review
