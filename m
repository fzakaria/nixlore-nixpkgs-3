From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm_9: 9.0.0 -> 9.0.1
Date: Thu, 02 Jan 2020 03:36:01 +0000
Message-ID: <76771.c570111439@nixpkgs.nixlore.dev>
In-Reply-To: <76771@nixpkgs.nixlore.dev>
References: <76771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76771#issuecomment-570111439
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, musl cc-wrapper tests "fail" since the test attempts to use `<sanitizer/asan_interface.h>`.  This failure is pre-existing.
