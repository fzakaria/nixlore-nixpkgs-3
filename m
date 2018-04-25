From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krb5Full has lots of "non-dev" binaries in the dev output
Date: Wed, 25 Apr 2018 15:46:31 +0000
Message-ID: <39424.c384335359@nixpkgs.nixlore.dev>
In-Reply-To: <39424@nixpkgs.nixlore.dev>
References: <39424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39424#issuecomment-384335359
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin - as part of that PR I'm moving the binaries back to the standard output because I had exactly the same issue. Specifically commit a772b51.

Hopefully that one is being merged soon, otherwise it might be worth cherry-picking and merging that separately.
