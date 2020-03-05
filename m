From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/opensmtpd: bump test (&build) timeout to 30m from 30s
Date: Thu, 05 Mar 2020 00:13:26 +0000
Message-ID: <81060.c594956194@nixpkgs.nixlore.dev>
In-Reply-To: <81060@nixpkgs.nixlore.dev>
References: <81060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81060#issuecomment-594956194
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, I didn't even imagine `meta.timeout` working this way when multiple builds are involved. IMHO this is a significant flaw in how it works, as the build time of a derivation can as a consequence vary hugely between builds, but I guess that's the way it is.

Anyway, thank you for having handled this!
