From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pysrt: init at 1.1.1
Date: Sat, 20 May 2017 08:21:16 +0000
Message-ID: <25884.rc117605044@nixpkgs.nixlore.dev>
In-Reply-To: <25884.rc117604036@nixpkgs.nixlore.dev>
References: <25884@nixpkgs.nixlore.dev> <25884.rc117604036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25884#discussion_r117605044
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9148,6 +9148,24 @@ in {
>      };
>    };
>  
> +  pysrt = buildPythonApplication rec {

Sorry, I read somewhere else (nixpkgs manual IIRC) that they should be added here, I'll move it.
`pysrt` is available both as a library and as an application, that's why it uses `buildPythonApplication`.
