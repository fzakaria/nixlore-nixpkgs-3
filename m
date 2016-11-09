From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang is slow on NixOS
Date: Wed, 09 Nov 2016 16:09:15 +0000
Message-ID: <19195.c259452476@nixpkgs.nixlore.dev>
In-Reply-To: <19195@nixpkgs.nixlore.dev>
References: <19195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19195#issuecomment-259452476
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) what are action items now?

As far as I understand, possible solutions are:
- Build 3.7 into static libraries
- Build with "-DLLVM_TARGETS_TO_BUILD=host" by default to avoid building support for all supported targets.
- Update default clang to clang-3.8+
