From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk8: armv7l support
Date: Sun, 16 Jul 2017 12:21:19 +0000
Message-ID: <27419.c315605811@nixpkgs.nixlore.dev>
In-Reply-To: <27419@nixpkgs.nixlore.dev>
References: <27419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27419#issuecomment-315605811
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, well the fix seems obvious enough: I just added the missing arg to the only other place that calls that function. Whatever you ran should work this time, I think.
