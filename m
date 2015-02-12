From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update gnupg21 package to gpg-2.1.2
Date: Thu, 12 Feb 2015 16:32:12 +0000
Message-ID: <6315.c74102462@nixpkgs.nixlore.dev>
In-Reply-To: <6315@nixpkgs.nixlore.dev>
References: <6315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6315#issuecomment-74102462
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid rebuilding, you should work off of the unstable channel rather than master. So:
1. Run nixos-version
2. Checkout the hash printed above
3. git cherry-pick your commit
4. Test

I also have a branch at my repository which is automatically updated to track the unstable channel if you want to use that: https://github.com/spwhitt/nixpkgs/tree/channel-unstable
