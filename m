From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 190405.003.2019.04.01.19 -> 1
Date: Thu, 18 Jul 2019 20:06:48 +0000
Message-ID: <65021.c512967668@nixpkgs.nixlore.dev>
In-Reply-To: <65021@nixpkgs.nixlore.dev>
References: <65021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65021#issuecomment-512967668
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok - it works if you just add `eight_byte_overflow_large` to the `rm` statement following "these tests don't actually appear to generate overflows currently". At least this way we have a record of which things are and aren't triggering aborts.
