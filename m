From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.5.0 -> 1.7.0
Date: Sun, 07 Jan 2018 17:09:28 +0000
Message-ID: <33532.c355836983@nixpkgs.nixlore.dev>
In-Reply-To: <33532@nixpkgs.nixlore.dev>
References: <33532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33532#issuecomment-355836983
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it feasible that the test suite is indeterministic somehow? See e.g., https://github.com/NixOS/nixpkgs/pull/32762#pullrequestreview-84006859 where the build does pass.

Also, I see you indicate that you're not using sandboxing for testing, how do you eliminate the possibility of implicit dependencies & in general ensure reproducibility across systems?
