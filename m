From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.*: Assertion against building for Darwin
Date: Sat, 18 Jan 2020 14:59:10 +0000
Message-ID: <77952.c575906158@nixpkgs.nixlore.dev>
In-Reply-To: <77952@nixpkgs.nixlore.dev>
References: <77952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77952#issuecomment-575906158
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should remain possible to build the container on OSX, but get all binaries from cache or a nix-docker builder.
