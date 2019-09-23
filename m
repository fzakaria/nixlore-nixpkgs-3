From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/fuse permissions are too restrictive
Date: Mon, 23 Sep 2019 07:09:09 +0000
Message-ID: <68792.c533982901@nixpkgs.nixlore.dev>
In-Reply-To: <68792@nixpkgs.nixlore.dev>
References: <68792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68792#issuecomment-533982901
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with /dev/fuse for pkgs.sshfs can't mount remote sshfs as user only as root
la /dev/fuse                                                                                                                      10.6s
crw------- 1 root root 10, 229 Sep 23 14:36 /dev/fuse
 ~> sshfs user@10.0.1.1:/ ~/sshfs/
fuse: failed to open /dev/fuse: Permission denied

Any fix we can expect soon?
