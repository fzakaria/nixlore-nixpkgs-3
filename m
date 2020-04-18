From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cc-wrapper: -nostdlib doessn't mean not C++
Date: Sat, 18 Apr 2020 20:25:07 +0000
Message-ID: <85513.c615940649@nixpkgs.nixlore.dev>
In-Reply-To: <85513@nixpkgs.nixlore.dev>
References: <85513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85513#issuecomment-615940649
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see the contradiction. "isCpp=-1" disables linking to the standard c++ libraries, you can write C++ code with `-nosdlib`, but you would not be able to use the libraries anymore. Perhaps, should rename the variable instead.
