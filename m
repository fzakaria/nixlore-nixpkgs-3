From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cc-wrapper: -nostdlib doessn't mean not C++
Date: Mon, 03 Aug 2020 18:49:10 +0000
Message-ID: <85513.c668184142@nixpkgs.nixlore.dev>
In-Reply-To: <85513@nixpkgs.nixlore.dev>
References: <85513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85513#issuecomment-668184142
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well does `-nostdlib` actually affect lookup paths, or just what libraries are linked by the default? https://gcc.gnu.org/onlinedocs/gcc/Link-Options.html doen't mention search paths so I think it's just the latter.
