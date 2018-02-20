From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for CUDA and Tensorflow update
Date: Tue, 20 Feb 2018 17:35:49 +0000
Message-ID: <31507.c367056047@nixpkgs.nixlore.dev>
In-Reply-To: <31507@nixpkgs.nixlore.dev>
References: <31507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31507#issuecomment-367056047
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long absence, had some real life difficulties.

The hash may be the same for you @andersk but that means that it has changed over time and that is a problem. I can't reproduce it now; I'll rebase this work and check if it works -- we cannot determine nondeterminism cause until we hit it again.
