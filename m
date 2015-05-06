From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libev: Resolve build problem on OSX 10.9.5
Date: Wed, 06 May 2015 21:57:49 +0000
Message-ID: <7732.c99621014@nixpkgs.nixlore.dev>
In-Reply-To: <7732@nixpkgs.nixlore.dev>
References: <7732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7732#issuecomment-99621014
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're referring to the travis failure, the build error is in the raw log (the "Download log" link). Something about a hash mismatch for the ocaml-cstruct source archive. Possibly a transient error and surely unrelated to this PR. Travis does tend to fail for no good reason.

I believe this issue is a dup of https://github.com/NixOS/nixpkgs/issues/7275
