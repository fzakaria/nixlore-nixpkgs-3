From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: allow customizing the kernel RANDSTRUCT seed
Date: Sat, 12 Jan 2019 09:49:27 +0000
Message-ID: <53826.c453734432@nixpkgs.nixlore.dev>
In-Reply-To: <53826@nixpkgs.nixlore.dev>
References: <53826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53826#issuecomment-453734432
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit:  Exposing such a specialized feature in the general interface may seem a little ad-hoc.
Are we certain that the seed is only ever used for randstruct? If not, I could see adding it to the general interface, otherwise I'd prefer having this under the hardened module namespace.
