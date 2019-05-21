From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indent: 2.2.10 -> 2.2.12
Date: Tue, 21 May 2019 21:29:31 +0000
Message-ID: <61808.c494566066@nixpkgs.nixlore.dev>
In-Reply-To: <61808@nixpkgs.nixlore.dev>
References: <61808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61808#issuecomment-494566066
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something glibc specific was added, 7790868 should do the trick.
