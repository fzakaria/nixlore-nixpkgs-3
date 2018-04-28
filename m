From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: use RuntimeDirectory, StateDirectory
Date: Sat, 28 Apr 2018 19:48:12 +0000
Message-ID: <39083.c385201197@nixpkgs.nixlore.dev>
In-Reply-To: <39083@nixpkgs.nixlore.dev>
References: <39083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39083#issuecomment-385201197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I was to write a Tor test, what would you guys think of including it in the [tested jobset](https://hydra.nixos.org/job/nixos/trunk-combined/tested)? I'm accessing some of my servers (located behind a NAS) using Tor instead of dynamic DNS and if I had upgraded them, I would have lost access.
