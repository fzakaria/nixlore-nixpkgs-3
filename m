From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Thu, 26 Apr 2018 12:57:29 +0000
Message-ID: <39225.c384631522@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-384631522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. It is recommend to stay on the lts kernel for the time being. All I can say is, that there is no `/dev/zfs` created in the initrd when the kernel module is loaded. But I have not investigated it beyond that. Adding `boot.debug1` to the kernel command line will give interactive shell access for anyone interested in fixing it.
