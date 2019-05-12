From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi firmware fails to load after several suspends to RAM
Date: Sun, 12 May 2019 11:43:24 +0000
Message-ID: <58482.c491588253@nixpkgs.nixlore.dev>
In-Reply-To: <58482@nixpkgs.nixlore.dev>
References: <58482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58482#issuecomment-491588253
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reported that bug upstream https://bugzilla.kernel.org/show_bug.cgi?id=203521

The advice was to try kernel 5.1, I'll do that once it lands in release-19.03.

/cc @makefu
