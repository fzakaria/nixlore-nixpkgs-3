From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre doesn't build with PaX
Date: Thu, 20 Oct 2016 14:31:41 +0000
Message-ID: <19468.c255122655@nixpkgs.nixlore.dev>
In-Reply-To: <19468@nixpkgs.nixlore.dev>
References: <19468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19468#issuecomment-255122655
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you elaborate on the security holes introduced by disabling `mprotect()` hardening for build users (assuming sandboxing is enabled, of course)?
