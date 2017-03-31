From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iana-etc: 2.30 -> 20170317
Date: Fri, 31 Mar 2017 16:06:44 +0000
Message-ID: <24053.c290755542@nixpkgs.nixlore.dev>
In-Reply-To: <24053@nixpkgs.nixlore.dev>
References: <24053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24053#issuecomment-290755542
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Debians' netbase is not complete enough. They handpick and add only what they think is useful.
FreeBSD files are more complete but a little messy.
[Arch package](https://www.archlinux.org/packages/core/any/iana-etc/) is both complete and up-to-date.

At least this PR provides updated content now.
But relying on one external source to provide some system files is what has been done with the previous package. And it has proven unreliable over time.
