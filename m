From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:30:22 +0000
Message-ID: <553364.rc5119738650@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580276501@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580276501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119738650
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102003022.Q9LdkaPofX5Ul0KJfx8Ol9vUS7o4At6CWdBSj8j2Mhk@z>

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -3565,6 +3365,446 @@ runTests {
>      ];
>    };
>  
> +  testOptionToDoc = {

leaving `pkgs/test/` validation tests for a follow-up PR so this one stays focused on `lib/`
