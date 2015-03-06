From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LLVM, clang, and lldb 3.6
Date: Fri, 06 Mar 2015 14:53:39 +0000
Message-ID: <6668.c77570861@nixpkgs.nixlore.dev>
In-Reply-To: <6668@nixpkgs.nixlore.dev>
References: <6668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6668#issuecomment-77570861
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on #llvm (on OFTC) that the gcc dep is needed on Linux and will be for the foreseeable future, for crtbegin at least and for libgcc when not using compiler-rt
