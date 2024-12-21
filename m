From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sat, 21 Dec 2024 08:05:45 +0000
Message-ID: <85542.c2558043369@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-2558043369
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not a reason to close this. The interesting part of this PR is actually using it to bootstrap rust, not the package itself.

I'm going to mark this as a draft though as this hasn't seen activity in a while and needs broader consensus and/or more confidence in mrustc's ability to keep up with upstream rust so that we don't need to have an insanely long bootstrap chain with dozens of rustcs.

Edit: Was a draft anyways.
