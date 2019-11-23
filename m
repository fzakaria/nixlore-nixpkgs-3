From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS4 server with Kerberos does not work
Date: Sat, 23 Nov 2019 22:09:31 +0000
Message-ID: <72722.c557837347@nixpkgs.nixlore.dev>
In-Reply-To: <72722@nixpkgs.nixlore.dev>
References: <72722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72722#issuecomment-557837347
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress - the filesystem mounts, but no writes are possible, even when I have `kinit` the correct user. I've posted my work so far in #73989, and will have another look tomorrow - advice welcome.
