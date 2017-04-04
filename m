From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Tue, 04 Apr 2017 18:16:35 +0000
Message-ID: <24556.c291586852@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-291586852
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very interesting @wizeman.

So if I want to as you said, put the `/etc/hostid` file "_in the /etc directory inside Arch's initramfs (always! Even if you upgrade the kernel)_". Can I just copy the binary file on NixOS to `/etc/hostid` on arch and re-run `mkinitcpio -p linux`?
