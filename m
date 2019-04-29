From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox source and extension pack download site down
Date: Mon, 29 Apr 2019 11:48:12 +0000
Message-ID: <60350.c487548974@nixpkgs.nixlore.dev>
In-Reply-To: <60350@nixpkgs.nixlore.dev>
References: <60350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60350#issuecomment-487548974
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, they seem to have used certificate valid for download.oracle.com - not for download.virtualbox.org domain.

> The "correct" url is https://download.virtualbox.org. But apparently the people at Oracle renewed the SSL cert incorrectly or something. It seems like everyone is hoping it gets fixed sometime this week.
