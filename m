From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add bisq
Date: Thu, 01 Apr 2021 00:48:36 +0000
Message-ID: <69807.c811559772@nixpkgs.nixlore.dev>
In-Reply-To: <69807@nixpkgs.nixlore.dev>
References: <69807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69807#issuecomment-811559772
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now there's a lot of duplicated code, so I need to refactor it to get it ready for Nixpkgs. I plan to compare the current implementation (refactoring needs considered) with `gradle2nix`. If the latter can reduce the amount of code that needs to be maintained, I'll submit that implementation. If not, I'll submit a refactored version of the current implementation.

As for the new version of Bisq, it's already available in my NUR. So far it's working too.
