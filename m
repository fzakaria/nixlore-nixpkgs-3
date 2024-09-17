From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to represent license choice (disjunctively licensed software)
Date: Tue, 17 Sep 2024 19:48:25 +0000
Message-ID: <27566.c2356762864@nixpkgs.nixlore.dev>
In-Reply-To: <27566@nixpkgs.nixlore.dev>
References: <27566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27566#issuecomment-2356762864
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tldr; assign a list to meta.licenses, because that implies an **or** relationship.

The mentioned library is already packaged in nixpkgs- search for "gmp" and "gmp-with-cxx" to observe single licensed and dual licensed software packaged.
