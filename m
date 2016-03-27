From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Workaround Skype segfault
Date: Sun, 27 Mar 2016 12:37:50 +0000
Message-ID: <14245.c202055891@nixpkgs.nixlore.dev>
In-Reply-To: <14245@nixpkgs.nixlore.dev>
References: <14245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14245#issuecomment-202055891
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar We just don't need it -- only Skype needs 32-bit Clang-built Qt4, and I don't see any reasons to build it on x86_64.
