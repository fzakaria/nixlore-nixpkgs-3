From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ckb/ckb-next: 0.2.9 -> 0.3.2, and cleanup
Date: Mon, 22 Oct 2018 12:34:26 +0000
Message-ID: <40043.c431822084@nixpkgs.nixlore.dev>
In-Reply-To: <40043@nixpkgs.nixlore.dev>
References: <40043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40043#issuecomment-431822084
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr I've pushed an updated version of this PR. Changes are:

* Upgraded to version 0.3.2
* Rebased onto master to fix merge conflicts
* Moved alias to `pkgs/top-level/aliases.nix` as requested
* Added an entry to the 19.03 release notes

P.S. Github's UI appears to be behaving weirdly for me: on some page loads, the head commit of `kierdavis/ckb-update-and-cleanup` is wrong, resulted in outdated logs/diffs being shown as if they are current. When reviewing please double-check that the most recent commit on the branch is `7a0d8496537a8b31a0697a8d08fa042837fb467c`.
