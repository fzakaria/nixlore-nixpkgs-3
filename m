From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.3 -> 18.2.4
Date: Wed, 07 Nov 2018 22:52:49 +0000
Message-ID: <49597.c436807540@nixpkgs.nixlore.dev>
In-Reply-To: <49597@nixpkgs.nixlore.dev>
References: <49597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49597#issuecomment-436807540
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill this release has the cache fix

> util: Change remaining uint32 cache ids to sha1

so we should be able to remove our patch, but it's not going to cause any harm as long as there are no conflicts.
