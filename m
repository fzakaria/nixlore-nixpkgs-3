From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bjoern: fix test result checking
Date: Sat, 01 Jun 2019 11:40:54 +0000
Message-ID: <62055.c497937585@nixpkgs.nixlore.dev>
In-Reply-To: <62055@nixpkgs.nixlore.dev>
References: <62055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62055#issuecomment-497937585
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm no such luck I'm afraid - applying that patch to either 2.2.3 or 3.0.0 causes the py37 tests to fail. (of course we could always conditionally apply the patch :)
