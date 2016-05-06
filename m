From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken swraid boot/shutdown sequence
Date: Fri, 06 May 2016 06:02:35 +0000
Message-ID: <15226.c217354469@nixpkgs.nixlore.dev>
In-Reply-To: <15226@nixpkgs.nixlore.dev>
References: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226#issuecomment-217354469
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the uninformed ... what is the danger of letting processes continue running and leak to the next stage?

I think it increases the chance that the initramfs will be used after
the pivot, consuming a bit of RAM.
