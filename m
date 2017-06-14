From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages_latest: core_extended and pa_test broken under both 17.03 and unstable
Date: Wed, 14 Jun 2017 00:39:36 +0000
Message-ID: <26143.c308287054@nixpkgs.nixlore.dev>
In-Reply-To: <26143@nixpkgs.nixlore.dev>
References: <26143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26143#issuecomment-308287054
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this since it seems it may have been overlooked. Pa_test is deprecated so that likely explains the breakage, but I don't see any reason why core_extended shouldn't be building on 17.03.
