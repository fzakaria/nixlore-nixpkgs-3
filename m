From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: don't sort link flags
Date: Sat, 28 Mar 2020 14:41:40 +0000
Message-ID: <83379.c605456325@nixpkgs.nixlore.dev>
In-Reply-To: <83379@nixpkgs.nixlore.dev>
References: <83379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83379#issuecomment-605456325
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 06:28 28.03.20, symphorien wrote:
> Added a regression test.

Nice! That looks good. I picked that test to master (locally) and
verified that it does indeed fail there. When applied on this branch it
works as advertised.

Thank you for puttin in the effort! I know it isn't straight forward. We
lack documentation and comments on the test "framework".

One last thing: can you retitle the last commit as below?

> buildRustCrateTests: add regression test for link order

(or similar)

Otherwise it looks good and I am ready to merge that in :)
