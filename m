From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change occurrences of gcc to the more general cc
Date: Fri, 19 Dec 2014 17:33:46 +0000
Message-ID: <5392.c67669623@nixpkgs.nixlore.dev>
In-Reply-To: <5392@nixpkgs.nixlore.dev>
References: <5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5392#issuecomment-67669623
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem unreasonable to call it cc, even if it has to have a gcc-compatible "UI". Clang has a mostly gcc-compatible interface but it still isn't gcc. It seems weird to build the required interface into the variable name.
