From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updated haskell-wreq to 0.3.0
Date: Thu, 11 Dec 2014 13:13:20 +0000
Message-ID: <5293.c66616861@nixpkgs.nixlore.dev>
In-Reply-To: <5293@nixpkgs.nixlore.dev>
References: <5293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5293#issuecomment-66616861
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to keep multiple versions of the same package unless we absolutely have to. The way to deal with the current situation is to notify upstream and ask them to release an update for the packages blocking the wreq update.

If those maintainers don't respond, then we can try adding `jailbreak = true` to the offending packages to see whether they just build with the new wreq version.
