From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: systemd couldn't unmount NFS mount
Date: Sun, 20 Mar 2016 22:16:19 +0000
Message-ID: <2377.c199046636@nixpkgs.nixlore.dev>
In-Reply-To: <2377@nixpkgs.nixlore.dev>
References: <2377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2377#issuecomment-199046636
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch No, the same issue would likely also be the case if one would try to umount any file system which is currently in use by merely being inside a directory on that file system. This behaviour exists on every Linux system I know. I don't think it belongs in NixOS, because it breaks an abstraction.
