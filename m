From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.0-rc3 -> 2019-04-01
Date: Mon, 15 Apr 2019 20:32:40 +0000
Message-ID: <58795.c483407461@nixpkgs.nixlore.dev>
In-Reply-To: <58795@nixpkgs.nixlore.dev>
References: <58795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58795#issuecomment-483407461
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.8.0-rc4 isn't out because master has show-stopping, data-losing bugs. This selected commit is likely to have these bugs. https://github.com/zfsonlinux/zfs/pull/8607

It is zfsUnstable, but I fear that many people switched to it when it was an `0.8.0-rc*` for encryption, and now they will have no choice but either:

 - run a totally unreleased version, with severe and known bugs
 - stay back on an old nixpkgs
 - destroy and recreate their data to not use 0.8.0.
