From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.59c -> 2.64c
Date: Sun, 26 Apr 2020 18:53:32 +0000
Message-ID: <85950.c619605131@nixpkgs.nixlore.dev>
In-Reply-To: <85950@nixpkgs.nixlore.dev>
References: <85950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85950#issuecomment-619605131
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Don't worry about acknowledging my commits, squash them, actually probably worth a mention to spread the blame when it all blows up ;)
2. If there is a canonical answer to this, I don't know it. I guess it depends to what extent we find it _works_ with other llvm versions (I haven't tried others, I have to compile llvm enough as it is...). e.g. if we find it blows up with anything other than `llvm_9`, there's little point in giving users that knob to twiddle.
