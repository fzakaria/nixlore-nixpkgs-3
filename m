From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Fri, 19 Oct 2018 15:24:15 +0000
Message-ID: <26520.c431400764@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#issuecomment-431400764
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, since I upgraded to a TR4 1950X, I am no longer able to test this patch. For other reasons[1] I cannot configure Nix such that it ever uses the full CPU capacity of my machine.

[1] Specifically, the build daemon uses a ton of memory. So do compilers, etc. 32GB of memory isn't enough to gain 32-way parallelism in the builds; I have to configure it with a max of 12 threads.
