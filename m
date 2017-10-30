From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: remove $out/bin/__pycache__ in fixup phase
Date: Mon, 30 Oct 2017 06:47:03 +0000
Message-ID: <30915.c340357151@nixpkgs.nixlore.dev>
In-Reply-To: <30915@nixpkgs.nixlore.dev>
References: <30915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30915#issuecomment-340357151
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I wrote before it needs to go in `postFixup` of `mk-python-derivation.nix`. If you read that part you'll see that issue has been handled there ;)
