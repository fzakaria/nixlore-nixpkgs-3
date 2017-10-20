From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to prevent a requireFile derivation from being garbage-collected?
Date: Fri, 20 Oct 2017 14:17:56 +0000
Message-ID: <30609.c338219787@nixpkgs.nixlore.dev>
In-Reply-To: <30609@nixpkgs.nixlore.dev>
References: <30609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30609#issuecomment-338219787
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could create an out link somewhere so that it won't be garbage-collected.
