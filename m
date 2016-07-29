From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man pages no longer available
Date: Fri, 29 Jul 2016 17:16:23 +0000
Message-ID: <15392.c236238985@nixpkgs.nixlore.dev>
In-Reply-To: <15392@nixpkgs.nixlore.dev>
References: <15392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15392#issuecomment-236238985
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai: `man3` is auto-moved by the generic code https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh#L143. I didn't add any general magic for `man2`, because I couldn't see any package providing them except for explicit manual packages.
