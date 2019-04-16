From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.0-rc3 -> 2019-04-01
Date: Tue, 16 Apr 2019 02:44:53 +0000
Message-ID: <58795.c483489781@nixpkgs.nixlore.dev>
In-Reply-To: <58795@nixpkgs.nixlore.dev>
References: <58795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58795#issuecomment-483489781
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 0.8.0-rc4 isn't out because master has show-stopping, data-losing bugs. This selected commit is likely to have these bugs. [zfsonlinux/zfs#8607](https://github.com/zfsonlinux/zfs/pull/8607)

But that referenced bug is also part of 0.8.0-rc3. So stopping this PR because that bug looks scary doesn't actually change anything.
