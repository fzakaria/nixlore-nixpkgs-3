From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Private Per User Journals in `/var/log` have the wrong owners/permissions
Date: Tue, 22 Jul 2014 09:37:48 +0000
Message-ID: <3341.c49717495@nixpkgs.nixlore.dev>
In-Reply-To: <3341@nixpkgs.nixlore.dev>
References: <3341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3341#issuecomment-49717495
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might have something to do with it. Nothing mentions needing posix ACL when using ZFS. https://github.com/zfsonlinux/zfs/issues/170#issuecomment-27348094

I'll activate it and test some things out. I noticed that getfacl refers to posix acl, and when acl is not supported, it defaults on standard linux permissions.
