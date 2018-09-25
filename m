From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Tue, 25 Sep 2018 18:44:53 +0000
Message-ID: <43833.c424457062@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-424457062
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's okay to revert if this is causing the issue, but I thought those failures were unrelated. https://github.com/NixOS/nixpkgs/commit/ba5717a6f5d2e474a4caf65a1be5750469b447bd was supposed to fix any lingering issues in missing bash.

But anyway, this is definitely not a high priority feature so a revert is definitely okay if it causes any serious issues.
