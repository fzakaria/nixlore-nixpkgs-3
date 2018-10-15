From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/misc: init
Date: Mon, 15 Oct 2018 10:39:39 +0000
Message-ID: <48439.c429798585@nixpkgs.nixlore.dev>
In-Reply-To: <48439@nixpkgs.nixlore.dev>
References: <48439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48439#issuecomment-429798585
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'll change it to `allowUserNamespaces`

Apart from that, any thoughts on having a module for this compared to just adding the assert to the profile? I'm not sure at present what else could go into this module, but I'm thinking some of the other hardened profile things could be reified as options here, to aid discovery and overriding for users of the profile. But unless that happens, I'm not sure the module is justifiable?
