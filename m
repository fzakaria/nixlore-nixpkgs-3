From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper: skip known-broken sanitizer cases
Date: Thu, 31 May 2018 00:53:43 +0000
Message-ID: <41284.c393366320@nixpkgs.nixlore.dev>
In-Reply-To: <41284@nixpkgs.nixlore.dev>
References: <41284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41284#issuecomment-393366320
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm so this doesn't affect the libstdc++ ones? That's very very odd, as the sanitizer runtimes don't come from either.
