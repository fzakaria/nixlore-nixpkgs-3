From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/eval-config: document NIXOS_EXTRA_MODULE_PATH
Date: Sun, 12 Nov 2017 21:28:19 +0000
Message-ID: <31418.rc150424163@nixpkgs.nixlore.dev>
In-Reply-To: <31418.patch.1cc97befd555@nixpkgs.nixlore.dev>
References: <31418@nixpkgs.nixlore.dev> <31418.patch.1cc97befd555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31418#discussion_r150424163
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/importing-modules.xml b/nixos/doc/manual/development/importing-modules.xml
> @@ -0,0 +1,82 @@
> [...]
> +    ];
> +
> +  services.exampleModule.enable = true;
> +}
> +</programlisting>
> +
> +<para>
> +If the list of modules you need to import grows large, you can move

Whether the list grows large or not is irrelevant; it's always possible to keep it outside. I would drop this example as it doesn't add anything.
