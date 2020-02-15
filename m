From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: fix build by migrating off legacy fetchCargo implementation
Date: Sat, 15 Feb 2020 23:10:56 +0000
Message-ID: <80209.c586650023@nixpkgs.nixlore.dev>
In-Reply-To: <80209@nixpkgs.nixlore.dev>
References: <80209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80209#issuecomment-586650023
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.  This built and passed all of test cases for me locally (using NixOS with sandboxing), and built for ofBorg, but appears to have just failed on Hydra . . . any ideas?  

https://hydra.nixos.org/build/112870138
