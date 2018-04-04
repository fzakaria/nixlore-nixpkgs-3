From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: Fix coercedTo check
Date: Wed, 04 Apr 2018 15:06:47 +0000
Message-ID: <36638.c378634179@nixpkgs.nixlore.dev>
In-Reply-To: <36638@nixpkgs.nixlore.dev>
References: <36638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36638#issuecomment-378634179
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I added some tests. One thing I'm not sure about is whether this assert: https://github.com/NixOS/nixpkgs/blob/db5f8fa096af618b39c06f5c37a4031a3eaae59e/lib/types.nix#L430 is still needed, because now the check gets performed in `check` already, so it shouldn't even get to that point with an invalid type.
