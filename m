From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix mysql test after #63862
Date: Wed, 03 Jul 2019 06:53:49 +0000
Message-ID: <64199.c507965312@nixpkgs.nixlore.dev>
In-Reply-To: <64199@nixpkgs.nixlore.dev>
References: <64199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64199#issuecomment-507965312
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I had to use writeScript for the executable bit.
Now the test fails when i put a syntax error into initialScript :+1:
