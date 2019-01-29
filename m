From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Tue, 29 Jan 2019 20:45:16 +0000
Message-ID: <54813.c458700145@nixpkgs.nixlore.dev>
In-Reply-To: <54813@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#issuecomment-458700145
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Fixed all of the findings. I had to disable tests for `python-vagrant`, when patched the right way, they seem to interact with qemu in some way.
