From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: 1.5.9 -> 1.5.10
Date: Sat, 22 Feb 2020 17:04:10 +0000
Message-ID: <80648.c589976327@nixpkgs.nixlore.dev>
In-Reply-To: <80648@nixpkgs.nixlore.dev>
References: <80648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80648#issuecomment-589976327
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting @ajs124:
> Why don't these just fetch the same source, in the first place?

`riot-desktop` needs some additional files that are not present in the pre-compiled tarball that `riot-web` uses.
