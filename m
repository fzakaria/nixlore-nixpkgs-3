From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 15:48:54 +0000
Message-ID: <6166.c73531315@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73531315
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes have been brewing for months and the longer they stay off master, the longer we don't have working darwin on nixpkgs and the further divergence there is, creating more work to merge it in. Nothing requires you to use the latest stdenv when testing new non-stdenv changes, and the whole reason we have a stable branch is so that we can move quickly on master. Why make everyone batch it up, you can batch it up at your own convenience by simply pinning stdenv where you like it until you're ready for a change.

Changes have sat in staging/stdenv-updates for months to years. As long as these changes are not in master, we can't reasonably move forward with the work of upstreaming pure-darwin.
