From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add Prometheus 2 service in parallel with 1.x version (continuation)
Date: Mon, 08 Apr 2019 21:12:55 +0000
Message-ID: <58255.c481010188@nixpkgs.nixlore.dev>
In-Reply-To: <58255@nixpkgs.nixlore.dev>
References: <58255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58255#issuecomment-481010188
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbgi @fpletz I was thinking of adding https://github.com/NixOS/nixpkgs/commit/60507ccf85a25a9f2e7263cf82e4848b7e14ebce to this PR to add a bit more backwards compatibility by keeping the `services.prometheus.dataDir` directory. This might allow this PR to be backported to 19.03. What do you think? If you agree with the commit, I'll add it to the PR and [update the 19.09 release notes accordingly](https://github.com/NixOS/nixpkgs/commit/aa4168179b3c1d0bfaaa7d3b7f4700c7b5c54635).
