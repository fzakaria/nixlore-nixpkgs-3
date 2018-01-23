From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-{4,5}: prefer python3, much friendlier for cross
Date: Tue, 23 Jan 2018 15:09:20 +0000
Message-ID: <34178.c359819755@nixpkgs.nixlore.dev>
In-Reply-To: <34178@nixpkgs.nixlore.dev>
References: <34178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34178#issuecomment-359819755
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I didn't consider potential impact on Darwin... cc @LnL7 @copumpkin will this be a problem?

(if it's a big problem, we can revert until other llvm/clang cross-compilation pieces are ready)
