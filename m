From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Safe" auto-upgrades
Date: Tue, 13 Nov 2018 21:59:54 +0000
Message-ID: <34902.c438454352@nixpkgs.nixlore.dev>
In-Reply-To: <34902@nixpkgs.nixlore.dev>
References: <34902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-438454352
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A true safe upgrade would fully virtualize everything. For example, if a ZFS is upgraded I would like a VM started that tests whether running a program that reads every file on the file system runs correctly. Unless the outcome of this issue is something like that, I don't see the point.

Similarly for changes like the change of naming schemes of networking devices. 

If whatever solution you come up with doesn't account for these issues, I would consider it a useless feature.
