From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Thu, 12 Oct 2017 13:56:11 +0000
Message-ID: <30088.c336144956@nixpkgs.nixlore.dev>
In-Reply-To: <30088@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#issuecomment-336144956
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if we could fetch the dependencies ourselves given that we have all the hashes? It would be a problem for git dependencies but at least it's a start.

Anyone wants to write a POC that converts the cargo.lock hashes into fetchurl invocations and then buildEnv the vendor/ folder?
