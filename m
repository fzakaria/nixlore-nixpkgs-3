From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpaPackages.elpy: bugfix
Date: Thu, 12 Sep 2019 16:38:28 +0000
Message-ID: <68376.c530907035@nixpkgs.nixlore.dev>
In-Reply-To: <68376@nixpkgs.nixlore.dev>
References: <68376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68376#issuecomment-530907035
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this! The reference in all-packages.nix, `inherit (pythonPackages) elpy;`, should also be dropped to get rid of any trace of the old python package. It's currently at line `17965`; GitHub won't let me reference it - the file seems to be too big.
