From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Wed, 07 Oct 2026 20:34:29 +0000
Message-ID: <567590.rc4211690803@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4202304397@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4202304397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4211690803
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007203429.wBpVuhb2oKg0dWXcz3YxCHBzlpiEpodSAdEnKbb8jL0@z>

> diff --git a/pkgs/development/python-modules/markdown-to-confluence/default.nix b/pkgs/development/python-modules/markdown-to-confluence/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    requests
> +    truststore
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "cattrs"
> +    "orjson"
> +    "pymdown-extensions"

I'll mark this as resolved, but I'm still running the passthrough tests on those.
