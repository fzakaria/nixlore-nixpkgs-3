From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 2.9.0 -> 3.0.1
Date: Fri, 06 Oct 2017 14:26:23 +0000
Message-ID: <30131.c334770477@nixpkgs.nixlore.dev>
In-Reply-To: <30131@nixpkgs.nixlore.dev>
References: <30131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30131#issuecomment-334770477
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jackd` is added to `PATH` in https://github.com/NixOS/nixpkgs/pull/30131/files#diff-45e93847b5b5683d70e6655296434353R86
What I suspect from sonic-pi running instruction is that if you run `pulseaudio` you need to allow `jackd` to use a soundcard with `pasuspender`.
