From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for libcxx and specific clang version
Date: Tue, 25 Oct 2016 12:38:33 +0000
Message-ID: <19834.c256022864@nixpkgs.nixlore.dev>
In-Reply-To: <19834@nixpkgs.nixlore.dev>
References: <19834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19834#issuecomment-256022864
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin : 

> My sense is that if you used clangStdenv, you'd automatically get the -nostdinc and libcxx in scope, as well as toolset = "clang" and so on.

Yes, you're right. Not with clangStdenv, but It correctly builds against libcxx with libcxxStdenv actually.
My problem is that I need to build boost with clang_38 (not clang_37 which is the default) and I'm probably doing something wrong as it fails...
