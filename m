From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: bump copybuf, disable utmp/wtmp when not supported (musl)
Date: Wed, 24 Jan 2018 00:43:09 +0000
Message-ID: <34207.c359981782@nixpkgs.nixlore.dev>
In-Reply-To: <34207@nixpkgs.nixlore.dev>
References: <34207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34207#issuecomment-359981782
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, sorry about that.  Noticed too that this only matters when building bootstrapTools using `useMusl` but *not* using `enableMinimal`, which I don't think is currently used in nixpkgs. Might as well do things right, though! :)
