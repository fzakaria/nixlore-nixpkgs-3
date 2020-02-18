From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.03-backport] knot: keyFiles, no dynamicUser
Date: Tue, 18 Feb 2020 18:25:50 +0000
Message-ID: <80172.c587612338@nixpkgs.nixlore.dev>
In-Reply-To: <80172@nixpkgs.nixlore.dev>
References: <80172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80172#issuecomment-587612338
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect this doesn't need a line in NixOS release notes, as migrating from `DynamicUser=yes` should be compatible, right?  I think even switching back and forth should work OK thanks to systemd adjusting ownership automatically.
