From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate explicit setting of `phases = [...]`
Date: Wed, 23 Oct 2024 16:01:01 +0000
Message-ID: <28910.c2432725977@nixpkgs.nixlore.dev>
In-Reply-To: <28910@nixpkgs.nixlore.dev>
References: <28910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28910#issuecomment-2432725977
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that is an exception. It can also just disable buildPhase

...and `configurePhase`, and `checkPhase`, and `fixupPhase`, and `installCheckPhase`, and `distPhase`? `phases = [...];` is a lot clearer and robust.
