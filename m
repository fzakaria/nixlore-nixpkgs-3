From: "jnsaff" <jnsaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway
Date: Mon, 03 Apr 2017 14:52:57 +0000
Message-ID: <23090.c291167481@nixpkgs.nixlore.dev>
In-Reply-To: <23090@nixpkgs.nixlore.dev>
References: <23090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23090#issuecomment-291167481
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I am planning to fix this with when updating to the next release of sway. If you need it earlier you are welcome to submit a PR.

Sway 0.12.1 has a bug that prevents it working on Nix but there is a commit (https://github.com/SirCmpwn/sway/commit/8306b886e9d24a5bbeafedf315724f97b3ae86d4) in master that should be included in the next release and fix it.

So if you need it now, submit a PR which includes xwayland on current version or wait till next Sway release to include xwayland as a dependency.
