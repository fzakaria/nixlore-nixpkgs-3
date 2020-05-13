From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Wed, 13 May 2020 18:07:35 +0000
Message-ID: <83630.c628156858@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-628156858
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised at how much stuff indirectly depends on this. I guess cargo is using it for something, not sure what other non-leaf packages use it. I'm also wondering why ofborg slapped the more extreme labels on here when I added the test; AFAIK the addition of the test file shouldn't affect anything at all unless you explicitly build the test by name (should I be adding it to `installShellFiles.passthru.tests`? I'm not familiar with that).
