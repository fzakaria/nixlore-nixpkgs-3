From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Aarch64 (ARM64) support
Date: Thu, 07 Sep 2017 10:27:23 +0000
Message-ID: <22117.c327760123@nixpkgs.nixlore.dev>
In-Reply-To: <22117@nixpkgs.nixlore.dev>
References: <22117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22117#issuecomment-327760123
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I missed this information: is there interest in having aarch64 support in 17.09? (i.e. binaries + CI on Hydra)  Currently [the jobset](https://hydra.nixos.org/jobset/nixos/release-17.09) is only for `x86_64-linux`, as we dropped `i686-linux`.  /cc @globin, @fpletz.

I believe it wouldn't put additional significant strain on the build farm, as large rebuilds aren't frequent on stable branches, and aarch64-linux tend lately not to be the most over-queued platform on Hydra anyway.  On the other hand, if there was no interest, it would be probably useless...
