From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify kernel build
Date: Thu, 17 Apr 2014 13:32:43 +0000
Message-ID: <2296.c40713947@nixpkgs.nixlore.dev>
In-Reply-To: <2296@nixpkgs.nixlore.dev>
References: <2296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2296#issuecomment-40713947
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the qemu module defines `requiredKernelConfig` but as far as I can tell it's not actually checked. In any case, getting every NixOS module to specify its kernel module dependencies is never going to work because we have no way to validate that the dependency specifications are complete.
