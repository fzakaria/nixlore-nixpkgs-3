From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: 3.3.13 -> 3.3.15
Date: Sat, 26 May 2018 13:23:41 +0000
Message-ID: <41082.c392261241@nixpkgs.nixlore.dev>
In-Reply-To: <41082@nixpkgs.nixlore.dev>
References: <41082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41082#issuecomment-392261241
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase this PR on the `staging` branch since it causes a mass rebuild. `staging` has  `procps-ng` 3.3.14, so you'll need to modify your change to bump  3.3.14 -> 3.3.15.
