From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gitlab: 11.10.8 -> 12.0.3
Date: Sat, 27 Jul 2019 12:34:51 +0000
Message-ID: <64550.c515680891@nixpkgs.nixlore.dev>
In-Reply-To: <64550@nixpkgs.nixlore.dev>
References: <64550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64550#issuecomment-515680891
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the hashes of `libgit2/git2go`, `lightstep/lightstep-tracer-go` and `uber/jaeger-client-go` are now different :confused:

I opened https://github.com/NixOS/nixpkgs/pull/65468 to fix that.
