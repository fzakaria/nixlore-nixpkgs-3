From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LLVM, clang, and lldb 3.6
Date: Fri, 06 Mar 2015 15:09:10 +0000
Message-ID: <6668.c77573537@nixpkgs.nixlore.dev>
In-Reply-To: <6668@nixpkgs.nixlore.dev>
References: <6668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6668#issuecomment-77573537
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dammit :smile:. We're using compiler-rt on darwin, so I assume we could at least whittle the dependency down to just crtbegin, right?
