From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: add x86_64-darwin to platforms.
Date: Mon, 14 Oct 2019 19:53:13 +0000
Message-ID: <70846.c541885573@nixpkgs.nixlore.dev>
In-Reply-To: <70846@nixpkgs.nixlore.dev>
References: <70846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70846#issuecomment-541885573
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent history on Hydra does not show any failures for amd64-linux.
Can't we just set `doCheck = !stdenv.isDarwin;` as part of this PR instead ? (julia or nim are similar compilers examples)
