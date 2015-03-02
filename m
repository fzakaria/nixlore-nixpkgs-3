From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gawk segfault
Date: Mon, 02 Mar 2015 04:20:43 +0000
Message-ID: <6554.c76656800@nixpkgs.nixlore.dev>
In-Reply-To: <6554@nixpkgs.nixlore.dev>
References: <6554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6554#issuecomment-76656800
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by ec019485d6b84d680d1a91a8f7ac8d94a57c95f4. I know dad86b4f544db4d497e4bbe769dec0bb3e9cfbd7 was committed for a reason but the tradeoff of breaking nixpkgs completely on Yosemite isn't worth it.
