From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_13: 1.13.8 -> 1.13.11, stop setting GOPATH
Date: Sat, 16 May 2020 00:41:02 +0000
Message-ID: <87913.c629562222@nixpkgs.nixlore.dev>
In-Reply-To: <87913@nixpkgs.nixlore.dev>
References: <87913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87913#issuecomment-629562222
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed that this was for 1.13, oops.

I thought this would have a large amount rebuilds, but I remembered we migrated away from 1.13 (so nothing should be depending on a previously-removed package...). You're right; thanks for correcting me!
