From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udis86: init at 1.7.2
Date: Mon, 05 Aug 2019 18:25:35 +0000
Message-ID: <66099.rc310733464@nixpkgs.nixlore.dev>
In-Reply-To: <66099.patch.09781e81c315@nixpkgs.nixlore.dev>
References: <66099@nixpkgs.nixlore.dev> <66099.patch.09781e81c315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66099#discussion_r310733464
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/udis86/default.nix b/pkgs/development/tools/udis86/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://udis86.sourceforge.net;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ timor ];
> +    description = ''
> +      Udis86 is an easy-to-use, minimalistic disassembler library (libudis86)

don't need to repeat ourselves :), and i think there's a preference to keep it on one line for the short description without a period at the end.
```suggestion
      Easy-to-use, minimalistic x86 disassembler library (libudis86)
```
