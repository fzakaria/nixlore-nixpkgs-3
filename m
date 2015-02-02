From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update EFL and Enlightenment
Date: Mon, 02 Feb 2015 23:08:17 +0000
Message-ID: <6003.c72558598@nixpkgs.nixlore.dev>
In-Reply-To: <6003@nixpkgs.nixlore.dev>
References: <6003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6003#issuecomment-72558598
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matejc, I've updated the PR accordingly. But if I understood @vbgl 's problem correctly, then he couldn't build an example because pkg-config did not provide all dependencies. That isn't fixed with the changes though. To my understanding it would require to rewrite the pkg-config definitions of efl/elementary to work with the nixos-special-non-common-patched version of pkg-config.

Well, but for now I think you could just merge it.
