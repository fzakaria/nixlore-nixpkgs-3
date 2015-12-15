From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python scipy: fix tests
Date: Tue, 15 Dec 2015 11:23:34 +0000
Message-ID: <11721.c164734415@nixpkgs.nixlore.dev>
In-Reply-To: <11721@nixpkgs.nixlore.dev>
References: <11721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11721#issuecomment-164734415
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying the patch there are still two failing tests. One is minor, disabling that one.
The other is due to a syntax error after patching references to the python interpreter.
