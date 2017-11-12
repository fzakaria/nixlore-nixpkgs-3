From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/eval-config: document NIXOS_EXTRA_MODULE_PATH
Date: Sun, 12 Nov 2017 21:29:17 +0000
Message-ID: <31418.rc150424196@nixpkgs.nixlore.dev>
In-Reply-To: <31418.patch.1cc97befd555@nixpkgs.nixlore.dev>
References: <31418@nixpkgs.nixlore.dev> <31418.patch.1cc97befd555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31418#discussion_r150424196
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/importing-modules.xml b/nixos/doc/manual/development/importing-modules.xml
> @@ -0,0 +1,82 @@
> [...]
> +</programlisting>
> +
> +<para>
> +The environment variable <literal>NIXOS_EXTRA_MODULE_PATH</literal> is
> +an absolute path to a NixOS module that is included alongside the
> +Nixpkgs NixOS modules. Like any NixOS module, this module can import
> +additional modules. Using the same module list as the previous
> +example, you could do:

Drop
> Using the same module list as the previous example, you could do:
