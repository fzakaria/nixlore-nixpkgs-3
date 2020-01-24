From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #78426 from Mic92/tmpfiles
Date: Fri, 24 Jan 2020 17:22:54 +0000
Message-ID: <78426.c578222677@nixpkgs.nixlore.dev>
In-Reply-To: <78426@nixpkgs.nixlore.dev>
References: <78426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78426#issuecomment-578222677
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be worth having some sort of test which asserts that all of the tmpfiles provided by systemd are either installed or explicitly rejected?
