From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: valgrind doesn't work on non-NixOS
Date: Tue, 06 Oct 2020 19:52:52 +0000
Message-ID: <55096.c704516773@nixpkgs.nixlore.dev>
In-Reply-To: <55096@nixpkgs.nixlore.dev>
References: <55096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55096#issuecomment-704516773
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@furrycatherder I spotted this issue while looking into some unrelated problems I'm having with valgrind on macOS.

I noticed that the Valgrind derivation has been updated a few times since you posted this. If you're still using Gentoo, Nix, and Valgrind, can you confirm whether you still see this problem without `-fno-builtin-strlen` in the CFLAGS?
