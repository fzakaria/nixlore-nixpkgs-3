From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.iso_minimal has a nondeterministic disk guid
Date: Mon, 25 Nov 2019 10:26:10 +0000
Message-ID: <74047.c558090553@nixpkgs.nixlore.dev>
In-Reply-To: <74047@nixpkgs.nixlore.dev>
References: <74047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74047#issuecomment-558090553
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, this sounds very promising, also is one more step towards https://r13y.com :-) cc @grahamc 

yeah, just hashing over the input hash and converting that to the uuid format somehow sounds reasonable.
