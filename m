From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use rump kernel fs-utils to build disk images instead of a VM
Date: Tue, 06 Oct 2015 16:11:24 +0000
Message-ID: <10257.c145914926@nixpkgs.nixlore.dev>
In-Reply-To: <10257@nixpkgs.nixlore.dev>
References: <10257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10257#issuecomment-145914926
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaner in the sense of having fewer implicit dependencies on OS-specific kernel behavior :smile:

But yeah, I guess certain things like Grub would be more difficult without an actual block device. I just find it frustrating that all these things make it so hard to operate directly on disk images.
