From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Mon, 14 Sep 2015 20:44:49 +0000
Message-ID: <9848.c140200480@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-140200480
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Sep 14, 2015 at 01:32:59PM -0700, Arseniy Seroka wrote:

> You have to mount it by root and it will be accessible to users via
> these options. (That is what I do).

Apologies, I don't follow.  If you're mounting it as root, then what
do "user" and "users" give you?  I thought they were only for allowing
mounting as non-root.  Are they useful with filesystems without
permissions to give group and other permissions or something?
