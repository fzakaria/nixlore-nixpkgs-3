From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris executables do not run
Date: Tue, 01 May 2018 00:43:46 +0000
Message-ID: <39655.c385570722@nixpkgs.nixlore.dev>
In-Reply-To: <39655@nixpkgs.nixlore.dev>
References: <39655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39655#issuecomment-385570722
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill awesome, thanks for the ideas: (1): worked. I had inspected (2) before, which had `/usr/local/nvidia/lib:/usr/local/nvidia/lib64` - this seemed reasonable, and was unavoidable afaik due to running it in an nvida cuda container, but I `unset` it and had the same result - not sure what is up with this, but I guess I can inspect the shell wrapper later to see how it helps.
