From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNSCrypt project is closed.
Date: Sun, 07 Jan 2018 12:50:49 +0000
Message-ID: <33540.c355820747@nixpkgs.nixlore.dev>
In-Reply-To: <33540@nixpkgs.nixlore.dev>
References: <33540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33540#issuecomment-355820747
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's feasible that we can recover some functionality via unbound (it supports dnscrypt, though I've never actually tried it) or dns-over-tls. I'll be looking into that after removal.
