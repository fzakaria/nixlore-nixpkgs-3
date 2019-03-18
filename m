From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lab: generate and install zsh completion
Date: Mon, 18 Mar 2019 20:32:36 +0000
Message-ID: <57842.c474089231@nixpkgs.nixlore.dev>
In-Reply-To: <57842@nixpkgs.nixlore.dev>
References: <57842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57842#issuecomment-474089231
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kalbasit Any reason why the outputs for `buildGoModule` are firstly `out` wherein `buildGoPackage` it was `bin`?

It seems it's more that `buildGoModule` has a single output by default ("out"), where `buildGoPackage` would have two -- which I'm sure there's a reason for but I don't know it :).  May be good to sort this out or make them consistent, dunno.

Anyway, merging this as it should be ready now!
