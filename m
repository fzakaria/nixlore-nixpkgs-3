From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Mon, 26 Dec 2016 02:29:57 +0000
Message-ID: <21268.c269150014@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-269150014
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm going through actually testing cross building now. My plan is to first introduce `buildPackages` without changing any *cross* hashes (native hashes are already unchanged) by making dubious decisions, and then clean up those dubious decisions. That should be the first and second commit after the the merger of the split-off PRs.

If someone likes, I could split this remaining PR again along those lines of laying a hash-preserving foundation and then really cleaning up.
