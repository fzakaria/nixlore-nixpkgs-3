From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building libreoffice-fresh (5.2.1.2)
Date: Thu, 29 Sep 2016 10:37:47 +0000
Message-ID: <19071.c250430822@nixpkgs.nixlore.dev>
In-Reply-To: <19071@nixpkgs.nixlore.dev>
References: <19071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19071#issuecomment-250430822
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't remember setting it when I was creating the pool, but I might or might not have used `-O normalization=formD` back then.

Does normalization of file names happen on all operations?

The test file name looks like normal utf-8, though.

Can you manually create and delete a directory with name
`\xE6\x9C\xAA\xE5\x91\xBD\xE5\x90\x8Dzhgb18030` 
(i.e. `未命名zhgb18030`)? That's what the test wants to do.
