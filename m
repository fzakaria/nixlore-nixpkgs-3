From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Speed up cross callHackage by using native source
Date: Wed, 02 Oct 2019 21:01:30 +0000
Message-ID: <70192.c537678973@nixpkgs.nixlore.dev>
In-Reply-To: <70192@nixpkgs.nixlore.dev>
References: <70192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70192#issuecomment-537678973
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those wondering, source does doesn't really have a host platform per-se, it is agnostic so it doesn't much matter which `runCommand` we use. Ideally the hashes would also be the same, since there's no C compiler or anything, but that's unsolved tech debt.
