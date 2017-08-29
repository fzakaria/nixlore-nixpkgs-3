From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fuse3: init at 3.1.1
Date: Tue, 29 Aug 2017 22:11:33 +0000
Message-ID: <28409.c325819524@nixpkgs.nixlore.dev>
In-Reply-To: <28409@nixpkgs.nixlore.dev>
References: <28409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28409#issuecomment-325819524
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Sorry for my late reply & thanks for testing it. If you don't mind I'll resolve the last TODOs (might have to wait until next week) and merge it after the branch off, since it isn't that important ATM and `sshfs 2.10` is probably better for `17.09` anyway.

> I can use the old sshfs as well as the new version in parallel.

I would've replaced sshfs 2.x with 3.x, because of the following note from the 2.10 release:
> This is a maintenance release of the SSHFS 2.x line.
Please use a SSHFS 3.x release if you can!

Is that ok or should I keep sshfs 2.x and add a new attribute for 3.x (`sshfs3`)?
