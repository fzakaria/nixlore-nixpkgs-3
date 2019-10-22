From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.6.1 -> 3.6.2
Date: Tue, 22 Oct 2019 15:23:23 +0000
Message-ID: <71674.c545016213@nixpkgs.nixlore.dev>
In-Reply-To: <71674@nixpkgs.nixlore.dev>
References: <71674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71674#issuecomment-545016213
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks gtk3 and possibly a bunch of themes so we reverted this in staging-next: https://github.com/NixOS/nixpkgs/pull/71221#issuecomment-543655706

Relevant upstream issue: https://github.com/sass/libsass/issues/3006
