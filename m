From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding an incorrect(?) fileSystem."/foo/bar" with fsType "bindfs" results in a killed SSH connection
Date: Sun, 17 Jul 2016 20:27:48 +0000
Message-ID: <17047.c233202159@nixpkgs.nixlore.dev>
In-Reply-To: <17047@nixpkgs.nixlore.dev>
References: <17047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17047#issuecomment-233202159
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this would fall under "nofail" discussed in the lower half of #1858, but it seems questionable how to choose which FSs are "critical" and which aren't.
