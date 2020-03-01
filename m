From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding mount options for swap
Date: Sun, 01 Mar 2020 16:18:16 +0000
Message-ID: <6603.c593114957@nixpkgs.nixlore.dev>
In-Reply-To: <6603@nixpkgs.nixlore.dev>
References: <6603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6603#issuecomment-593114957
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since this issue got new visits again, i've uploaded https://github.com/ikervagyok/nixpkgs/commit/d02c472d668e55e54e455493a0b495dc0d2db371, which is a start. I've also looked into unifying `filesystems` and `swapDevices`, but it seems a lot of work if such a change doesn't get merged.
