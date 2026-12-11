From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: miscellaneous tidying
Date: Fri, 11 Dec 2026 15:52:04 +0000
Message-ID: <595660.rc4890154689@nixpkgs.nixlore.dev>
In-Reply-To: <595660.rc4818035685@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev> <595660.rc4818035685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#discussion_r4890154689
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211155204.ek6PABt39htrcB5do9DqXH7YwhK5gQSE9jCkJsarVM0@z>

> diff --git a/pkgs/build-support/fetchgit/deterministic-git b/pkgs/build-support/fetchgit/deterministic-git

> I'm not managing to spot any out-of-tree usage that isn't an outdated Nixpkgs fork or an implementation that doesn't depend on Nixpkgs in the first place. `flutter.nix`'s readme says it's obsolete itself.

Given this finding, I second your decision not to add a release note.
