From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cadvisor: expose interval options
Date: Mon, 27 May 2019 21:06:26 +0000
Message-ID: <62071.c496305666@nixpkgs.nixlore.dev>
In-Reply-To: <62071@nixpkgs.nixlore.dev>
References: <62071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62071#issuecomment-496305666
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm although, if there are even more options in the CLI, it might make more sense to just have an `extraOptions` NixOS option to pass additional CLI options.
