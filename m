From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go get x509: failed to load system roots and no roots provided
Date: Sat, 21 Nov 2015 07:15:52 +0000
Message-ID: <10875.c158601767@nixpkgs.nixlore.dev>
In-Reply-To: <10875@nixpkgs.nixlore.dev>
References: <10875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10875#issuecomment-158601767
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

go being unable to interoperate with the system keychain is a known issue (`hub` is also broken), though it needs more investigation. The keychain interface code has also changed drastically between go 1.4 and 1.5, so it might be worth whichever is the other version of the compiler?
