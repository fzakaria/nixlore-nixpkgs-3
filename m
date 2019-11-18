From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.CF: workaround intermittent CFRuntime.c failures
Date: Mon, 18 Nov 2019 21:50:37 +0000
Message-ID: <73572.c555225606@nixpkgs.nixlore.dev>
In-Reply-To: <73572@nixpkgs.nixlore.dev>
References: <73572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73572#issuecomment-555225606
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. I'm looking into updating the stdenv and bootstrap-tools to llvm_9, but that will probably be a longer term project and won't be something we can pull into 19.09.
