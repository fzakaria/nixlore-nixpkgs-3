From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: Work around cross-compilation issue with gcc 7
Date: Sun, 25 Feb 2018 21:32:10 +0000
Message-ID: <35529.c368346594@nixpkgs.nixlore.dev>
In-Reply-To: <35529@nixpkgs.nixlore.dev>
References: <35529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35529#issuecomment-368346594
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I can confirm the segfault behavior occurred on aarch64-musl as well (with gcc7) and that this fix resolved the problem.  Thanks!
