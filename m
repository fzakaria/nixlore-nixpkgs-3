From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect broken in virt-viewer
Date: Thu, 15 Mar 2018 14:55:48 +0000
Message-ID: <36533.c373404574@nixpkgs.nixlore.dev>
In-Reply-To: <36533@nixpkgs.nixlore.dev>
References: <36533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36533#issuecomment-373404574
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should not require a setuid wrapper, if the user is in the appropriate group and has read/write access to the devices.

If you read the error description, there is a problem with the symlink.
This was working on former versions of the package @xeji
