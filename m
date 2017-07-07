From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `tmpOnTmpfs` feature from #23912
Date: Fri, 07 Jul 2017 22:54:58 +0000
Message-ID: <27189.c313811445@nixpkgs.nixlore.dev>
In-Reply-To: <27189@nixpkgs.nixlore.dev>
References: <27189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27189#issuecomment-313811445
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra:
1. I wanted to keep the interface unchanged for people who already have set this option, otherwise i'd make two options: `boot.tmpOnTmpfs.enable` and `boot.tmpOnTmpfs.size`.
2. can you give me any pointers how to tackle this? this would be a major refactoring, if i understand correctly.
