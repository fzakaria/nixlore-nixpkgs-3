From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 05 Sep 2021 15:44:29 +0000
Message-ID: <85542.c913178377@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-913178377
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't see the problem of just adding this as a *separate* way of building rust, with the goal using it to create the bootstrap binaries. That doesn't wreck rebuild critical path length. What's the problem then?
