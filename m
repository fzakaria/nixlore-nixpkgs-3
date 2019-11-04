From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samsung M2070 still not working
Date: Mon, 04 Nov 2019 05:41:31 +0000
Message-ID: <71815.c549229599@nixpkgs.nixlore.dev>
In-Reply-To: <71815@nixpkgs.nixlore.dev>
References: <71815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71815#issuecomment-549229599
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pasqui23 <notifications@github.com> writes:
> How could we check for unwrapped paths in a binary?

you can use

   strings file | grep unwrapped

or

   strings file | grep /nix/store
