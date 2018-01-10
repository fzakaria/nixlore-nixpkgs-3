From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: Remove dynamiccompile tests for Darwin too
Date: Wed, 10 Jan 2018 22:08:51 +0000
Message-ID: <33723.c356753567@nixpkgs.nixlore.dev>
In-Reply-To: <33723@nixpkgs.nixlore.dev>
References: <33723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33723#issuecomment-356753567
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These builds have sandboxing enabled, there's probably some impurity that's causing the failure.
