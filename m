From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM tests should not depend on any specific VM technology
Date: Wed, 02 Jun 2021 12:55:54 +0000
Message-ID: <5241.c853003373@nixpkgs.nixlore.dev>
In-Reply-To: <5241@nixpkgs.nixlore.dev>
References: <5241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5241#issuecomment-853003373
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably the major missing bit for NixOS tests to become extremely useful.

The current requirement of qemu needing hardware virtualization makes it really hard to use them on a CI.

If we had some kind of container backend, that would mean better integration with CIs.
