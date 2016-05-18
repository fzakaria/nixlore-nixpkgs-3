From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flash plugin via PPAPI -> NPAPI: how should I add this package?
Date: Wed, 18 May 2016 07:05:52 +0000
Message-ID: <10591.c219942949@nixpkgs.nixlore.dev>
In-Reply-To: <10591@nixpkgs.nixlore.dev>
References: <10591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10591#issuecomment-219942949
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Axiomatic- did you try patching [config_pepperflash.c](https://github.com/i-rinat/freshplayerplugin/blob/master/src/config_pepperflash.c#L32)?
