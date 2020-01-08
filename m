From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Additional redwax modules
Date: Wed, 08 Jan 2020 01:52:20 +0000
Message-ID: <76417.c571855781@nixpkgs.nixlore.dev>
In-Reply-To: <76417@nixpkgs.nixlore.dev>
References: <76417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76417#issuecomment-571855781
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dirkx thanks again for contributing this! I'm excited to see someone using apache `httpd` like this on NixOS.

> @aanderse is there a way to kick off the tests `raw' without firing up the kvm/qemu isolation (as this is 90+ second affair from the docker containers that I use) ?

I think NixOS tests are tied to qemu, but I don't know all the details because I've never looked at the implementation. If you post questions like this on https://discourse.nixos.org/ you will get great answers... better than I can give you :smile:
