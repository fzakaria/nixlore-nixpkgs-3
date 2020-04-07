From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clj-kondo: 2020.03.20 -> 2020.04.05
Date: Tue, 07 Apr 2020 11:48:19 +0000
Message-ID: <84354.c610340458@nixpkgs.nixlore.dev>
In-Reply-To: <84354@nixpkgs.nixlore.dev>
References: <84354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84354#issuecomment-610340458
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good to me. Unfortunately, graalvm8 is broken on master:
https://hydra.nixos.org/job/nixpkgs/trunk/graalvm8.x86_64-linux
I was able to build it with `graalvm11-ee`, I think it should work with `graalvm8` once it is fixed.
