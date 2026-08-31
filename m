From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] _3code: init at 0.8.4
Date: Mon, 31 Aug 2026 16:26:11 +0000
Message-ID: <544676.rc3896341148@nixpkgs.nixlore.dev>
In-Reply-To: <544676.patch.553c5124ce2d@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev> <544676.patch.553c5124ce2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676#discussion_r3896341148
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831162611.5Vsx6daAjGBa1bSltzr9SzWztcm9jA4kZ7y7o0xEx1A@z>

> diff --git a/pkgs/by-name/_3/_3code/package.nix b/pkgs/by-name/_3/_3code/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = {
> +    description = "Economical coding agent for OpenAI-compatible endpoints";
> +    homepage = "https://3code.capocasa.dev";
> +    changelog = "https://github.com/capocasa/3code/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "3code";
> +    maintainers = with lib.maintainers; [ rvveber ];

nit:
```suggestion
    maintainers = [ lib.maintainers.rvveber ];
```
