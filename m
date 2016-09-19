From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libagar: init at 1.5
Date: Mon, 19 Sep 2016 00:32:04 +0000
Message-ID: <18070.r485998@nixpkgs.nixlore.dev>
In-Reply-To: <18070@nixpkgs.nixlore.dev>
References: <18070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18070#pullrequestreview-485998
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The comments are also valid for the tests file.
Another option to two separate derivations would be to move the tests to a separate output (have a look at multiple outputs documentation), but I believe that only makes sense if their build script supports building everything in one go
