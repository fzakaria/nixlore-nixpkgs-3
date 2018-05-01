From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling LLVM fails because llvm-tblgen must be run.
Date: Tue, 01 May 2018 23:10:32 +0000
Message-ID: <39170.c385817095@nixpkgs.nixlore.dev>
In-Reply-To: <39170@nixpkgs.nixlore.dev>
References: <39170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39170#issuecomment-385817095
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me: https://github.com/TravisWhitaker/nixpkgs/commit/50a647ebaee9cb3f1f94a309b042b3282b56b399

Although, I'm not sure this is the "right" way to build a cross-compile-friendly package, and maybe the "right" way to do it is changing in light of the work you guys are doing right now.
