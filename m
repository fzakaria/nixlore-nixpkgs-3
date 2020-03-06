From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mongodb: fix ssl by upgrading 3.4.22 -> 3.4.24
Date: Fri, 06 Mar 2020 11:59:16 +0000
Message-ID: <81027.r370271831@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027#pullrequestreview-370271831
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks!
Including patches in the Nixpkgs tree is the less prefered way. Is there any possibility you could either upstream these patches or `fetchpatch` them from a source like a PR to upstream? If none of this is possible please document in the code where you got the patches from, e.g. wether you composed them yourself or where you found them.

Also could you squash your changes into a single commit? At the moment it would be sufficient to have these changes in one commit in Nixpkgs.
