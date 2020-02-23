From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: 2019-11-14 -> 2020-03-27
Date: Sun, 23 Feb 2020 09:57:42 +0000
Message-ID: <80875.c590051339@nixpkgs.nixlore.dev>
In-Reply-To: <80875@nixpkgs.nixlore.dev>
References: <80875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80875#issuecomment-590051339
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `rules_python` generates non-reproducible output; I submitted a PR upstream, and after that's been fixed, will bump the dependency in `gvisor` as well.
