From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gawk segfault
Date: Sun, 01 Mar 2015 23:47:33 +0000
Message-ID: <6554.c76639050@nixpkgs.nixlore.dev>
In-Reply-To: <6554@nixpkgs.nixlore.dev>
References: <6554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6554#issuecomment-76639050
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting dad86b4 as suggested does appear to fix the problem. This was easier to do than I initially realised because I didn't realise the commit that needs to be reverted is in the nixpkgs repo I cloned to my machine during the setup process.

Thanks @joelteon!
