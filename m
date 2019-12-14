From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libffi: 3.2.1 -> 3.3
Date: Sat, 14 Dec 2019 12:50:53 +0000
Message-ID: <74855.c565714276@nixpkgs.nixlore.dev>
In-Reply-To: <74855@nixpkgs.nixlore.dev>
References: <74855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74855#issuecomment-565714276
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the ecl build. More information on that [here](https://gitlab.com/embeddable-common-lisp/ecl/issues/302) and [here](https://trac.sagemath.org/ticket/21811#comment:20). We could temporarily fix that by reverting [this commit](https://github.com/libffi/libffi/commit/982b89c01aca99c7bc229914fc1521f96930919b).
