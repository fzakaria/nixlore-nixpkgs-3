From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-sdk-cpp does not work with cmake's find_package()
Date: Mon, 13 Nov 2023 16:45:32 +0000
Message-ID: <70075.c1808543223@nixpkgs.nixlore.dev>
In-Reply-To: <70075@nixpkgs.nixlore.dev>
References: <70075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70075#issuecomment-1808543223
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed by https://github.com/nixos/nixpkgs/commit/f7557ec309ef53a1ce615e411a4bf71864edcb86

Added a test to https://github.com/NixOS/nixpkgs/pull/267232
