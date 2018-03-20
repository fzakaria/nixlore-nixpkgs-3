From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spl/zfs: 0.7.6 -> 0.7.7
Date: Tue, 20 Mar 2018 10:15:25 +0000
Message-ID: <37424.c374543953@nixpkgs.nixlore.dev>
In-Reply-To: <37424@nixpkgs.nixlore.dev>
References: <37424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37424#issuecomment-374543953
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping unstable isn't enough as there is also the legacyCrypto branch which can't be bumped. Instead of forking the const.patch into two, I decided to drop it, as it's a fix for a grsecurity enabled kernel that's older than 3.8.0 (merged around 15.09). I would safely <3.8.0+grsecurity is an unsupported configuration in 18.09.
