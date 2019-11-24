From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchutils: various fixes
Date: Sun, 24 Nov 2019 19:02:32 +0000
Message-ID: <53449.c557917576@nixpkgs.nixlore.dev>
In-Reply-To: <53449@nixpkgs.nixlore.dev>
References: <53449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53449#issuecomment-557917576
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the issue is that it will change all the `fetchpatch` hashes, and I know of no reasonable way to update them all.
