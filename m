From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make hash-breaking cleanups avoided in #26007
Date: Tue, 27 Jun 2017 04:42:41 +0000
Message-ID: <26881.c311251398@nixpkgs.nixlore.dev>
In-Reply-To: <26881@nixpkgs.nixlore.dev>
References: <26881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26881#issuecomment-311251398
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least the cross tests still work, which ends up needing the guts of the mass rebuild just fine. Native coreutils has this test https://github.com/coreutils/coreutils/blob/master/tests/install/install-C.sh fails for some reason, however:

 - failing http://hydra.nixos.org/build/55310577/nixlog/1
 - old succeeding http://hydra.nixos.org/build/52471889/nixlog/1
