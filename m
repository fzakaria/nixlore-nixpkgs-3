From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cython: 0.28.5 -> 0.29
Date: Mon, 22 Oct 2018 21:35:20 +0000
Message-ID: <48838.c431997060@nixpkgs.nixlore.dev>
In-Reply-To: <48838@nixpkgs.nixlore.dev>
References: <48838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48838#issuecomment-431997060
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer. I also just noticed that I forgot to take out/investigate an entry to `excludedTests`. Although I do wonder why FRidh's commit doesn't include it or anything else because for me there was a test failure without that.
