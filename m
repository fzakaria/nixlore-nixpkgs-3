From: "xpe" <xpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Wed, 16 Jun 2021 19:35:46 +0000
Message-ID: <62353.c862658491@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-862658491
X-GitHub-Login: xpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball wrote:

> It’s a workaround for the fact that the lack of support for UseKeychain breaks everything. It’s a way to ensure your .ssh/config can be read by Nix OpenSSH while still benefiting from keychain integration when using the system-provided SSH.

I understand what you are saying. Still, we are writing these comments in the *context* of this particular ticket, whose purpose is to request that Nix packages make a change to support macOS Keychain integration.

Definitions aside, let's see if we can solve the core problem.
