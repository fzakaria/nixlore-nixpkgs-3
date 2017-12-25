From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: explicitly disable lmdb
Date: Mon, 25 Dec 2017 13:14:14 +0000
Message-ID: <32951.c353868846@nixpkgs.nixlore.dev>
In-Reply-To: <32951@nixpkgs.nixlore.dev>
References: <32951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32951#issuecomment-353868846
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to be expected with unsandboxed builds, of course, but seeing as the expression already disables lots of stuff explicitly I suppose it makes sense to do so for lmbd as well. Thank you.
