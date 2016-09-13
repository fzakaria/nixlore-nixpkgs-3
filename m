From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libiconv-osx is borken on macOS 10.12 Sierra
Date: Tue, 13 Sep 2016 04:55:57 +0000
Message-ID: <18461.c246573797@nixpkgs.nixlore.dev>
In-Reply-To: <18461@nixpkgs.nixlore.dev>
References: <18461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18461#issuecomment-246573797
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked carefully yet but it sounds like a major change to `db` as it involves C++ namespaces. I will take a closer look, but it might not be feasible to fix.

Would the `cxxSupport` change you mentioned use `gcc` to compile `db` rather than `clang`?

(I'm sorry for the noise in this thread, it's clearly unrelated to `libiconv` and we should probably move it to a new issue.)
