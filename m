From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix erroneous hard-coded source path
Date: Fri, 28 Feb 2020 01:14:29 +0000
Message-ID: <81203.r366106850@nixpkgs.nixlore.dev>
In-Reply-To: <81203@nixpkgs.nixlore.dev>
References: <81203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81203#pullrequestreview-366106850
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately, you are the fourth person to hit this, when there's an open PR already fixing it :( 

See here for details:
https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-591145896

I'll try to ask around and find someone with commit rights who can merge https://github.com/NixOS/nixpkgs/pull/80262, which I think supersedes your fix here.
