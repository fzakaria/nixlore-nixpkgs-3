From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to mount nfs shares as user in dolphin using KDE
Date: Wed, 14 Mar 2018 14:10:38 +0000
Message-ID: <24913.c373034140@nixpkgs.nixlore.dev>
In-Reply-To: <24913@nixpkgs.nixlore.dev>
References: <24913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24913#issuecomment-373034140
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the security.wrappers for mount doesn't work for me using a cifs mount.
When I do a `mount /mnt/share` as a regular user, I get: `mount: /mnt/share: operation permitted for root only`.
