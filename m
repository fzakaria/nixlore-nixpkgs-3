From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Thu, 25 Feb 2016 20:31:24 +0000
Message-ID: <13447.c188969085@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-188969085
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we use the upstream systemd units? Looks like they're not currently installed by the mdadm package.
