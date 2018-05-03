From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ruby: 2.3.6 -> 2.3.7, 2.4.3 -> 2.4.4, 2.5.0 -> 2.5.1
Date: Thu, 03 May 2018 20:25:19 +0000
Message-ID: <39928.c386425122@nixpkgs.nixlore.dev>
In-Reply-To: <39928@nixpkgs.nixlore.dev>
References: <39928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39928#issuecomment-386425122
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the darwin failure is:

    linking miniruby
    ld: framework not found Foundation
    clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
    make: *** [Makefile:221: miniruby] Error 1
    builder for '/nix/store/4ffqylmb1ak3zkhl062c4djksdza1sjc-ruby-2.3.7.drv' failed with exit code 2

not sure what's that about
