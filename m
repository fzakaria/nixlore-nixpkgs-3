From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exa package is broken on nixos 18.09 channel
Date: Mon, 15 Oct 2018 23:35:50 +0000
Message-ID: <48489.c430050198@nixpkgs.nixlore.dev>
In-Reply-To: <48489@nixpkgs.nixlore.dev>
References: <48489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48489#issuecomment-430050198
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This affected both master and nixos-18.09, see the fix in https://github.com/NixOS/nixpkgs/pull/48020.

You don't see this issue on master or nixos-unstable, as the fix is
already present on these branches/channels.

The fix requires a lot of rebuilds. For that it was applied to the
staging-18.09 branch and it looks like this branch wasn't merged into
release-18.09 yet.
