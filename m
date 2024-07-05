From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: do not map `install_requires` to `propagatedBuildInputs`
Date: Fri, 05 Jul 2024 18:14:40 +0000
Message-ID: <30804.c2211248521@nixpkgs.nixlore.dev>
In-Reply-To: <30804@nixpkgs.nixlore.dev>
References: <30804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30804#issuecomment-2211248521
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like b9138b7c072f55dcfd7b8c0747c3c4291bd0b28e made it idiomatic to use `dependencies` instead of `propagatedBuildInputs`, but it looks like these are ultimately routed back to `propagatedBuildInputs`, so I imagine this is still an issue (7 years later).
