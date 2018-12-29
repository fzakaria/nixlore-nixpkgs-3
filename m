From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.2.2 -> 3.2.3
Date: Sat, 29 Dec 2018 19:24:03 +0000
Message-ID: <52920.c450514357@nixpkgs.nixlore.dev>
In-Reply-To: <52920@nixpkgs.nixlore.dev>
References: <52920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52920#issuecomment-450514357
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the `NEWS` file:
```
* Noteworthy changes in release 3.2.3 (2018-12-18) [stable]

** Bug fixes

  Properly support token constructors in C++ with types that include commas
  (e.g., std::pair<int, int>).  A regression introduced in Bison 3.2.
```
seems harmless enough.
