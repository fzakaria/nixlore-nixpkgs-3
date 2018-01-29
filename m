From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compile kernel with retpoline GCC support
Date: Mon, 29 Jan 2018 13:40:20 +0000
Message-ID: <34383.c361248084@nixpkgs.nixlore.dev>
In-Reply-To: <34383@nixpkgs.nixlore.dev>
References: <34383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34383#issuecomment-361248084
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have benchmarks on how much this costs, worst-case?

I mean, it should absolutely be enabled by default, but there *are* workloads for which Spectre mitigation is not absolutely required. If the cost is high enough then a configuration flag (with suitably severe wording) might be warranted.
