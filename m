From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 21:13:38 +0000
Message-ID: <553364.rc4591652776@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580276501@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580276501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4591652776
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116211338.8FkTNqkkBKP60XuWgmq6am0u_Bu1ZAMZYatoM1Zi1X8@z>

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -3565,6 +3365,446 @@ runTests {
>      ];
>    };
>  
> +  testOptionToDoc = {

That would be nice then, this lib would surely benefit from it I agree

It would be in pkgs/test/ though then, right?
