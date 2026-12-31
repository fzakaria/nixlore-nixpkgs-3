From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.13
Date: Thu, 31 Dec 2026 06:44:44 +0000
Message-ID: <594509.rc5106803374@nixpkgs.nixlore.dev>
In-Reply-To: <594509.rc5051701901@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev> <594509.rc5051701901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#discussion_r5106803374
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix

> Adding this would protect against an old version of Tor being used instead of extracting the new one.

Good idea -- I added some invalidation logic in the latest rev. Please review.
