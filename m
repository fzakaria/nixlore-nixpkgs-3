From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mktexpk tries to write to HOME
Date: Mon, 01 Apr 2019 17:59:51 +0000
Message-ID: <58697.c478681732@nixpkgs.nixlore.dev>
In-Reply-To: <58697@nixpkgs.nixlore.dev>
References: <58697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58697#issuecomment-478681732
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.launchpad.net/ubuntu/+source/apparmor/+bug/1010909 suggests it writes to `$TEXMFVAR`, which looks like it's getting set to something using `$HOME` by default. Maybe we need to set it?
