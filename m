From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build on release-17.09
Date: Thu, 16 Nov 2017 07:01:16 +0000
Message-ID: <31706.c344833806@nixpkgs.nixlore.dev>
In-Reply-To: <31706@nixpkgs.nixlore.dev>
References: <31706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31706#issuecomment-344833806
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we'll have to keep two rusts on stable, if we want to keep secure non-ESR FF in there and not upgrading rust for all _other_ use cases as well.  /cc 17.09 managers: @globin, @fpletz.
