From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catch: add separate derivation for the catch2 branch
Date: Tue, 05 Jun 2018 22:28:29 +0000
Message-ID: <41488.c394880717@nixpkgs.nixlore.dev>
In-Reply-To: <41488@nixpkgs.nixlore.dev>
References: <41488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41488#issuecomment-394880717
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's very much value in keeping both of them. As far as I can tell only `cpp-gsl` and `libjson-rpc-cpp` depend on catch. Both of them should work with Catch2. I'd say keep only catch2.
