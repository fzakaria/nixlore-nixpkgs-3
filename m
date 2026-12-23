From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Wed, 23 Dec 2026 00:20:05 +0000
Message-ID: <604293.c7973185664@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#issuecomment-7973185664
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223002005.Q4bI6J-7zPu0kLH7-73SdJ4cgypi-kt6iCTseeRwvUo@z>

No revert commits. We are doing this Clean around here. Did you read Contribution.md? Squash your commits and force push to this PR. No reviewer would pass this PR if they see thousands of revert commits.

And revert all unnecessary changes and stick to the fix and the maintainer addition, everything else can be done in a separate commit/PR.
