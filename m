From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: enable structuredAttrs
Date: Mon, 28 Dec 2026 02:11:15 +0000
Message-ID: <607798.c8136391861@nixpkgs.nixlore.dev>
In-Reply-To: <607798@nixpkgs.nixlore.dev>
References: <607798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607798#issuecomment-8136391861
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 3 packages failed to build:
> OVMFFull

This needs to be fixed or reverted, OVMFull is in the closure for nixosTests.installer.simpleUefiSystemdBoot which is a channel blocker.
