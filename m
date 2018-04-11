From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Wed, 11 Apr 2018 19:32:55 +0000
Message-ID: <37840.c380569915@nixpkgs.nixlore.dev>
In-Reply-To: <37840@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#issuecomment-380569915
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW looks like `hexdump` should come from `utillinux` (or `utillinuxMinimal`? not sure), it's not available in `procps` where we currently try to grab it from.

(I'd put together a PR but am currently rebuilding all the things to get to the point where I can test such.. haha)
