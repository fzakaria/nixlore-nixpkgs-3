From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl missing dynamic-linking
Date: Sun, 28 Jun 2015 14:19:19 +0000
Message-ID: <8543.c116286026@nixpkgs.nixlore.dev>
In-Reply-To: <8543@nixpkgs.nixlore.dev>
References: <8543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8543#issuecomment-116286026
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take it back. It's not totally unusable. You can compile like `musl-gcc -static`. It's just dynamic linking which it can't handle.

Might be interesting to try to build a completely statically linked system this way.
