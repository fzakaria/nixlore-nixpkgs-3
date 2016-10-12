From: "pradeepcheers" <pradeepcheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install NixOS on Thinkpad x1 carbon
Date: Wed, 12 Oct 2016 21:49:49 +0000
Message-ID: <19440.c253350151@nixpkgs.nixlore.dev>
In-Reply-To: <19440@nixpkgs.nixlore.dev>
References: <19440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19440#issuecomment-253350151
X-GitHub-Login: pradeepcheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill, 

My /dev/sda partition is as follows, Let me try changing `EFI` to `BIOS boot` using `fdisk` command. 
Is `cfdisk` same as `fdisk`?

`/dev/sda1 512M EFI System`
`/dev/sda2 238G Linux File System`

Thanks
