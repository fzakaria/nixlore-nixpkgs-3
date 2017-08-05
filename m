From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils on 17.03 broken since 359c8c9d9a97307c5bc3f7ee53449424fe0cd5a1
Date: Sat, 05 Aug 2017 17:13:35 +0000
Message-ID: <27815.c320455586@nixpkgs.nixlore.dev>
In-Reply-To: <27815@nixpkgs.nixlore.dev>
References: <27815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27815#issuecomment-320455586
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked d339dc762c73564cfbd20ab6c9be803e9c12e1e0 into `release-17.03`. The mailutils project should build fine with that. I don't know why I showed up in the bisect but I think the expat bump was unrelated to this issue.
