From: "ilovezfs" <ilovezfs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Should statically link against jemalloc on OSX
Date: Fri, 07 Jul 2017 20:51:30 +0000
Message-ID: <27223.c313789945@nixpkgs.nixlore.dev>
In-Reply-To: <27223@nixpkgs.nixlore.dev>
References: <27223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27223#issuecomment-313789945
X-GitHub-Login: ilovezfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB I agree with you that neovim should be fixed such that it can work with jemalloc dylib if possible. But in the meantime, until/unless that happens, it's usually best to distribute software that works if there are known workarounds that are effective.
