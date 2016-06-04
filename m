From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secp256k1: init (native lib, and python ffi bindings at 0.12.1)
Date: Sat, 04 Jun 2016 20:39:44 +0000
Message-ID: <15979.c223777080@nixpkgs.nixlore.dev>
In-Reply-To: <15979@nixpkgs.nixlore.dev>
References: <15979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15979#issuecomment-223777080
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm puzzled by the build failure. The `preConfigure` hook doesn't seem to be working on Travis.
