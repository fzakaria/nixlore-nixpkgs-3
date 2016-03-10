From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Thu, 10 Mar 2016 18:03:39 +0000
Message-ID: <13819.c194979507@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-194979507
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's better to view the individual files in github's UI, or some unusual tool (perhaps word-diff).

Yeah, you can also look at the individual files and compare with the parent commit. But I figure it's much easier to see what exactly is going on by just looking at the patch. Conceptually, this is a really simple, mechanical change (in fact, the JSON was dumped by a program).
