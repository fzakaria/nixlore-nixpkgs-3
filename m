From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Wed, 28 Nov 2018 21:48:02 +0000
Message-ID: <51025.c442617307@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-442617307
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe tools changed? Recent coreutils changed some behavior re:links, but just a possibility.  Here's the NEWS file in case it helps: https://github.com/coreutils/coreutils/blob/master/NEWS .

Dunno where that chmod comes from, maybe BusyBox...
