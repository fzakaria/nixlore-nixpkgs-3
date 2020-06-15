From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dasm: init at 2.20.13
Date: Mon, 15 Jun 2020 17:53:28 +0000
Message-ID: <84739.r430866702@nixpkgs.nixlore.dev>
In-Reply-To: <84739@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739#pullrequestreview-430866702
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The test directory and make target are called `test`, not `tests`. If you also add `doCheck`, nix will run the tests :)

Please also use 2 spaces for indentation instead of tabs.
