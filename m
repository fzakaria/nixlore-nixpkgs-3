From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ibus-engines.rime
Date: Tue, 01 Dec 2020 10:50:56 +0000
Message-ID: <87735.rc533315807@nixpkgs.nixlore.dev>
In-Reply-To: <87735.rc533295171@nixpkgs.nixlore.dev>
References: <87735@nixpkgs.nixlore.dev> <87735.rc533295171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87735#discussion_r533315807
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +       --replace '/usr' $out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    isIbusEngine = true;
> +    description = "Rime input method engine for IBus";
> +    homepage = "https://rime.im/";
> +    license = licenses.gpl3;

Fixed.  License is changed to gpl3Plus.
