From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Mon, 04 Sep 2017 19:50:32 +0000
Message-ID: <25426.c327020662@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-327020662
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed the DNS test, also gave kubernetes module a few fixes, thanks to @offlinehacker . Now I have working kubernetes nix function for testing virtually any kubernetes setup, right now the DNS test is working, e2e is running (but some tests are failing). Will push those two tests later today or tomorrow - I have to clean up the code a bit, hopefully someone else can help with writing various tests and specially fix e2e test itself which covers majority of cases.
